#ifndef SLEEP_QUEUE_HPP
#define SLEEP_QUEUE_HPP

#include "../h/TCB.hpp"
#include "../lib/hw.h"


class SleepQueue
{
public:
    static SleepQueue& getInstance();

    int put(TCB* thread, time_t sleepTime);
    void tick();

private:
    SleepQueue();
    struct SleepNode
    {
        TCB* thread;
        time_t relRemaining;
        SleepNode* next;
    };

    SleepNode* head;

    SleepNode* allocateNode(TCB* thread, time_t sleepTime);

    SleepQueue(const SleepQueue&) = delete;
    SleepQueue& operator=(const SleepQueue&) = delete;
};

#endif
