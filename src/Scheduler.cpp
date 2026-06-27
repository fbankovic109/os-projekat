#include "../h/Scheduler.hpp"

Scheduler::Scheduler()
    : head(nullptr), tail(nullptr) {}

Scheduler& Scheduler::getInstance()
{
    static Scheduler instance;
    return instance;
}

void Scheduler::put(TCB* thread)
{
    size_t size = (sizeof(Node) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    Node* node = (Node*)MemoryAllocator::getInstance().mem_alloc(size);

    if (!node) return;
    node->thread = thread;
    node->next = nullptr;

    if (!head)
    {
        head = tail = node;
    }else
    {
        tail->next = node;
        tail = node;
    }
}

TCB* Scheduler::get()
{
    if (!head) return nullptr;

    Node* currentNode = head;
    TCB* currentThread = currentNode->thread;

    if (head->next) head = head->next;
    else
    {
        head = nullptr;
        tail = nullptr;
    }


    MemoryAllocator::getInstance().mem_free((void*)currentNode);
    return currentThread;

}