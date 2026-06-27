#include "../h/KSemaphore.hpp"

KSemaphore::KSemaphore(unsigned init) :
    value((int)init),
    closed(false),
    head(nullptr),
    tail(nullptr)
{}

void* KSemaphore::operator new(size_t size) {
    size_t blocks =
        (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    return MemoryAllocator::getInstance().mem_alloc(blocks);
}

void KSemaphore::operator delete(void* ptr){
    MemoryAllocator::getInstance().mem_free(ptr);
}

int KSemaphore::block(unsigned n)
{
    TCB* running = TCB::getRunning();
    if (!running) return -1;

    size_t blocks = (sizeof(Node) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    Node* node = (Node*)MemoryAllocator::getInstance().mem_alloc(blocks);

    if (!node) return -1;
    node->thread = running;
    node->requested = n;
    node->next = nullptr;

    if (!head) head = tail = node;
    else
    {
        tail->next = node;
        tail = node;
    }

    running->setBlocked(true);
    TCB::dispatch();
    return 0;
}

TCB* KSemaphore::unblock()
{
    if (!head) return nullptr;
    Node* first = head;

    if (!head->next)
    {
        tail = nullptr;
    }
    head = head->next;
    TCB* released = first->thread;
    released->setBlocked(false);
    Scheduler::getInstance().put(released);

    MemoryAllocator::getInstance().mem_free(first);

    return released;
}

int KSemaphore::signal()
{
    return signal_n(1);
}

int KSemaphore::wait()
{
    return wait_n(1);
}

int KSemaphore::close()
{
    if (closed) return -1;

    closed = true;

    while (head)
    {
        TCB* thread = head->thread;
        thread->setWaitError(true);

        if (unblock() == nullptr)
        {
            return -1;
        }
    }

    return 0;
}

int KSemaphore::wait_n(unsigned n)
{
    if (closed) return -1;
    if (n == 0) return -1;

    if (value >= (int)n)
    {
        value -= (int)n;
    }
    else {
        TCB* running = TCB::getRunning();
        if (!running) return -1;
        running->setWaitError(false);
        if (block(n) < 0) return -1;
        if (running->getWaitError()) return -1;
    }

    return 0;

}

int KSemaphore::signal_n(unsigned n)
{
    if (closed) return -1;
    if (n == 0) return -1;

    value += (int)n;

    while (head && value >= (int)head->requested)
    {
        value -= (int)head->requested;

        if (unblock() == nullptr) return -1;
    }

    return 0;
}
