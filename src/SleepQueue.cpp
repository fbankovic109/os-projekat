#include "../h/SleepQueue.hpp"
#include "../h/MemoryAllocator.hpp"
#include "../h/Scheduler.hpp"

SleepQueue::SleepQueue() : head(nullptr) {}

SleepQueue& SleepQueue::getInstance()
{
    static SleepQueue instance;
    return instance;
}

SleepQueue::SleepNode* SleepQueue::allocateNode(TCB* thread, time_t sleepTime)
{
    size_t blocks = (sizeof(SleepNode) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    SleepNode* node = (SleepNode*)MemoryAllocator::getInstance().mem_alloc(blocks);
    if (node == nullptr) return nullptr;

    node->thread = thread;
    node->next = nullptr;
    node->relRemaining = sleepTime;

    return node;
}

int SleepQueue::put(TCB* thread, time_t sleepTime)
{
    if (thread == nullptr || sleepTime <= 0) return -1;

    SleepNode* current = head, *prev = nullptr;
    time_t remaining = sleepTime;
    while (current != nullptr && remaining > current->relRemaining)
    {
        remaining -= current->relRemaining;
        prev = current;
        current = current->next;
    }

    SleepNode* node = allocateNode(thread, remaining);

    if (node == nullptr) return -1;

    node->next = current;

    if (prev == nullptr) head = node;
    else prev->next = node;

    if (current != nullptr) current->relRemaining -= remaining;

    thread->setBlocked(true);

    return 0;
}

void SleepQueue::tick()
{
    if (head == nullptr) return;

    if (head->relRemaining > 0) head->relRemaining --;

    while (head != nullptr && head->relRemaining == 0)
    {
        SleepNode* current = head;
        head = head->next;

        TCB* unblockedThread = current->thread;
        unblockedThread->setBlocked(false);
        Scheduler::getInstance().put(unblockedThread);

        MemoryAllocator::getInstance().mem_free(current);
    }
}
