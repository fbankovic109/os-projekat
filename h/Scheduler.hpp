#ifndef SCHEDULER_HPP
#define SCHEDULER_HPP
#include "../h/TCB.hpp"
#include "../h/MemoryAllocator.hpp"

class Scheduler
{
public:
    static Scheduler& getInstance();

    TCB* get();
    void put(TCB* thread);

private:
    struct Node
    {
        TCB* thread;
        Node* next;
    };

    Scheduler();

    Node* head;
    Node* tail;

    Scheduler(const Scheduler&) = delete;
    Scheduler& operator=(const Scheduler&) = delete;
};

#endif
