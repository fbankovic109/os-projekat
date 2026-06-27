#ifndef CONSOLE_BUFFER_HPP
#define CONSOLE_BUFFER_HPP

class ConsoleBuffer
{

public:
    static constexpr unsigned BUFFER_SIZE = 256;

    ConsoleBuffer();

    int put(char c);
    int get(char &c);

    bool isEmpty() const;
    bool isFull() const;

private:


    char buffer[BUFFER_SIZE];
    unsigned head, tail;
    unsigned count;

};

#endif
