int main(void) {
    volatile unsigned char buf[8];

    for (int i = 0; i < 8; i++)
        buf[i] = 0;          // clear

    buf[0] = 0x11;           // byte stores into the same words
    buf[1] = 0x22;
    buf[5] = 0x33;

    int sum = 0;
    sum += buf[0];           // 0x11 = 17
    sum += buf[1];           // 0x22 = 34
    sum += buf[2];           // must still be 0
    sum += buf[5];           // 0x33 = 51
    return sum;              // 17+34+0+51 = 102 = 0x66
}