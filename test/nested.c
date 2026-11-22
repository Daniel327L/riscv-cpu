int c(void) { return 3; }
int b(void) { return c() + 12; }   // 15
int a(void) { return b() + 16; }   // 31
int main(void) {
    return a();              // 31 = 0x1f
}