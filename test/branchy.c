int main(void) {
    int acc = 0;
    for (int i = 1; i <= 24; i++) {
        if (i & 1) acc += 5;   // odd
        else       acc += 4;   // even
    }
    return acc;              // 12*5 + 12*4 = 108 = 0x6c
}