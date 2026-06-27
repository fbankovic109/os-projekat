#ifndef SYSCALL_CPP_HPP
#define SYSCALL_CPP_HPP

#include "../h/syscall_c.hpp"

void* operator new (size_t);
void operator delete (void*);


class Thread {
public:
    Thread (void (*body)(void*), void* arg);
    virtual ~Thread ();
    int start ();
    static void dispatch ();
    static int sleep (time_t);

protected:
    Thread ();
    virtual void run () {}

private:
    static void wrapper(void*);
    thread_t myHandle;
    void (*body)(void*); void* arg;
};


class Semaphore {
public:
    Semaphore (unsigned init = 1);
    virtual ~Semaphore ();
    int wait ();
    int signal ();
private:
    sem_t myHandle;
};


class PeriodicThread : public Thread {

public:
    void terminate ();
protected:
    PeriodicThread (time_t period);
    virtual void periodicActivation () {}
private:
    time_t period;
    static void periodicWrapper(void*);
};


class Console {
public:
    static char getc ();
    static void putc (char);
};

#endif
