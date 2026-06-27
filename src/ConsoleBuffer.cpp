#include "../h/ConsoleBuffer.hpp"

ConsoleBuffer::ConsoleBuffer() : head(0), tail(0), count(0) {}

bool ConsoleBuffer::isEmpty() const
{
    return count == 0;
}

bool ConsoleBuffer::isFull() const
{
    return count == BUFFER_SIZE;
}

int ConsoleBuffer::put(char c)
{
    if (isFull()) return -1;

    buffer[tail] = c;
    tail = (tail + 1) % BUFFER_SIZE;
    count++;
    return 0;
}

int ConsoleBuffer::get(char& c)
{
    if (isEmpty()) return -1;

    c = buffer[head];
    head = (head + 1) % BUFFER_SIZE;
    count--;
    return 0;
}
