#ifndef KCONSOLE_HPP
#define KCONSOLE_HPP

#include "../h/ConsoleBuffer.hpp"
#include "../h/KSemaphore.hpp"
#include "../lib/hw.h"
#include "../h/Scheduler.hpp"
#include "../h/MemoryAllocator.hpp"
#include "../h/TCB.hpp"

class KConsole
{
public:
    static KConsole& getInstance();

    int initializeKThread();

    void put (char c);

    char get();

    void handleInterrupt();

    void flush();

    static void outputConsumer(void*);
private:
    KConsole();

    KConsole(const KConsole&) = delete;
    KConsole& operator=(const KConsole&) = delete;

    ConsoleBuffer outputBuffer;
    ConsoleBuffer inputBuffer;

    KSemaphore outputItems;
    KSemaphore outputSpace;

    KSemaphore inputItems;
};

#endif
