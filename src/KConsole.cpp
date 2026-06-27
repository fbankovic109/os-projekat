#include "../h/KConsole.hpp"

KConsole::KConsole() :
    outputItems(0),
    outputSpace(ConsoleBuffer::BUFFER_SIZE),
    inputItems(0)
    {}

KConsole& KConsole::getInstance()
{
    static KConsole instance;
    return instance;
}

int KConsole::initializeKThread()
{
    size_t blocks = (DEFAULT_STACK_SIZE + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    void* stackBase = MemoryAllocator::getInstance().mem_alloc(blocks);
    if (!stackBase) return -1;

    unsigned long* stackTop = (unsigned long*)((char*)stackBase + DEFAULT_STACK_SIZE);

    TCB* outputThread = new TCB(outputConsumer, nullptr,
        stackTop, true);

    if (!outputThread)
    {
        MemoryAllocator::getInstance().mem_free(stackBase);
        return -1;
    }
    Scheduler::getInstance().put(outputThread);
    return 0;

}

void KConsole::put(char c)
{
    outputSpace.wait();
    outputBuffer.put(c);
    outputItems.signal();
}

void KConsole::outputConsumer(void*)
{
    KConsole& console = KConsole::getInstance();

    while (true)
    {
        console.outputItems.wait();

        char c;
        console.outputBuffer.get(c);
        console.outputSpace.signal();

        while ((*(volatile unsigned char*)CONSOLE_STATUS & (1 << 5)) == 0)
        {}

        *(volatile unsigned char*)CONSOLE_TX_DATA = c;
    }
}

char KConsole::get()
{
    inputItems.wait();
    char c;
    inputBuffer.get(c);
    return c;
}

void KConsole::handleInterrupt()
{
    while ((*(volatile unsigned char*)CONSOLE_STATUS & 1) != 0)
    {
        char c = *(volatile unsigned char*)CONSOLE_RX_DATA;

        if (!inputBuffer.isFull())
        {
            inputBuffer.put(c);
            inputItems.signal();
        }
    }
}

void KConsole::flush()
{
    while (!outputBuffer.isEmpty())
    {
        TCB::dispatch();
    }
}
