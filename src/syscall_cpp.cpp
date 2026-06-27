#include "../h/syscall_cpp.hpp"

void* operator new(size_t size)
{
    return mem_alloc(size);
}

void operator delete(void* ptr)
{
    mem_free(ptr);
}

char Console::getc()
{
    return ::getc();
}

void Console::putc(char c)
{
    ::putc(c);
}

Thread::Thread(void (*body)(void*), void* arg) :
    myHandle(nullptr),
    body(body),
    arg(arg)
{}

Thread::Thread() :
    myHandle(nullptr),
    body(nullptr),
    arg(nullptr)
{}

Thread::~Thread()
{
}

void Thread::wrapper(void* arg)
{
    Thread* thread = (Thread*)arg;
    if (thread->body)
    {
        thread->body(thread->arg);
    }
    else
    {
        thread->run();
    }
}

int Thread::start()
{
    if (myHandle != nullptr) return -1;
    return thread_create(&myHandle, Thread::wrapper, this);
}

void Thread::dispatch()
{
    thread_dispatch();
}

int Thread::sleep(time_t time)
{
    return time_sleep(time);
}

Semaphore::Semaphore(unsigned init) :
    myHandle(nullptr)
{
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore()
{
    if (myHandle) sem_close(myHandle);
}

int Semaphore::wait()
{
    return sem_wait(myHandle);
}

int Semaphore::signal()
{
    return sem_signal(myHandle);
}

PeriodicThread::PeriodicThread(time_t period) :
    Thread(PeriodicThread::periodicWrapper, this),
    period(period)
{
}

void PeriodicThread::periodicWrapper(void* arg)
{
    PeriodicThread* thread = (PeriodicThread*)arg;
    while (thread->period != 0)
    {
        thread->periodicActivation();

        if (thread->period != 0)
        {
            thread->sleep(thread->period);
        }
    }
}

void PeriodicThread::terminate()
{
    period = 0;
}








