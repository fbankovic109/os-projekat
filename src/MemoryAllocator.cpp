#include "../h/MemoryAllocator.hpp"

MemoryAllocator::MemoryAllocator() {
    freeHead = (FreeBlock*) HEAP_START_ADDR;

    freeHead->size = (char*) HEAP_END_ADDR - (char*) HEAP_START_ADDR;
    freeHead->next = nullptr;
}

MemoryAllocator& MemoryAllocator::getInstance() {

    static MemoryAllocator allocator;
    return allocator;
}

void* MemoryAllocator::mem_alloc(size_t size) {
    if (size == 0) return nullptr;
    size_t totalSize = size * MEM_BLOCK_SIZE + sizeof(FreeBlock);
    totalSize = (totalSize + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;

    FreeBlock* current = freeHead, *prev = nullptr;
    while (current != nullptr && current->size < totalSize)
    {
        prev = current;
        current = current->next;
    }

    if (current == nullptr) return nullptr;

    size_t rest = current->size - totalSize;
    if (rest >= MEM_BLOCK_SIZE + sizeof(FreeBlock))
    {
        FreeBlock* newBlock = (FreeBlock*)((char*)current + totalSize);
        newBlock->size = rest;
        newBlock->next = current->next;

        if (prev == nullptr) freeHead = newBlock;
        else prev->next = newBlock;

        current->size = totalSize;

    }
    else
    {
        if (prev == nullptr) freeHead = current->next;
        else prev->next = current->next;
    }

    current->next = nullptr;
    return (char*)current + sizeof(FreeBlock);
}



int MemoryAllocator::mem_free(void* ptr) {
    if (ptr == nullptr) return -1;

    FreeBlock* block = (FreeBlock*)((char*)ptr - sizeof(FreeBlock));
    FreeBlock* current = freeHead, *prev = nullptr;
    while (current != nullptr && (char*)current < (char*)block)
    {
        prev = current;
        current = current->next;
    }

    if (prev == nullptr)
    {
        block->next = current;
        freeHead = block;
    }
    else
    {
        block->next = current;
        prev->next = block;
    }

    if (current != nullptr && (char*)block + block->size == (char*)current)
    {
        block->size += current->size;
        block->next = current->next;
    }
    if (prev != nullptr && (char*)prev + prev->size == (char*)block)
    {
        prev->size += block->size;
        prev->next = block->next;
    }

    return 0;
}
