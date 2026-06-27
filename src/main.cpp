#include "../h/TCB.hpp"
#include "../h/TrapHandler.hpp"
#include "../h/KConsole.hpp"
#include "../h/syscall_cpp.hpp"

extern void userMain();

static volatile bool userMainFinished = false;

class UserMainThread : public Thread
{
protected:
    void run() override
    {
        userMain();
        userMainFinished = true;
    }
};

int main()
{
    initializeTrap();

    TCB* mainThread = new TCB();

    if (mainThread == nullptr)
    {
        return -1;
    }

    TCB::setRunning(mainThread);

    if (TCB::initializeIdle() < 0)
    {
        return -1;
    }

    if (KConsole::getInstance().initializeKThread() < 0)
    {
        return -1;
    }

    UserMainThread* userThread = new UserMainThread();

    if (userThread == nullptr)
    {
        return -1;
    }

    if (userThread->start() < 0)
    {
        delete userThread;
        return -1;
    }

    while (!userMainFinished)
    {
        Thread::dispatch();
    }

    for (int i = 0; i < 1000; i++)
    {
        Thread::dispatch();
    }

    delete userThread;

    return 0;
}