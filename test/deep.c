int deep(int n) {
    if (n == 0) return 0;
    return 1 + deep(n - 1);
}
int main(void) {
    return deep(25);         // 25 = 0x19
}