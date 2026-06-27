#ifndef KSEMAPHORE_HPP
#define KSEMAPHORE_HPP

#include "../h/TCB.hpp"
#include "../lib/hw.h"
#include "../h/Scheduler.hpp"

class KSemaphore
{
public:
    KSemaphore(unsigned init);

    int wait();
    int signal();
    int close();

    int wait_n(unsigned n);
    int signal_n(unsigned n);

    void* operator new(size_t size);
    void operator delete(void* ptr);

private:

    struct Node
    {
        TCB* thread;
        unsigned requested;
        Node* next;
    };

    int value;
    bool closed;

    Node* head;
    Node* tail;

    int block(unsigned n);
    TCB* unblock();
};

#endif
