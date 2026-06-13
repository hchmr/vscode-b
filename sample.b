extrn putchar, printf;
extrn gvec, flag;

main() {
    auto dval, oval, ptra, ptrb;

    dval = 15;
    oval = 017;
    flag = 1;

    gvec[0] = 'test';
    gvec[1] = 'ing*n';

    ptra = 42;
    ptrb = 99;
    flip(&ptra, &ptrb);

    if (ptra == 99) {
        printf("pass: %d & %o*n", ptra, oval);
    } else {
        printf("fail: *"%s*"*n", "err");
    }

    pdig(dval);
    putchar('*n');

    return(0);
}

flip(x, y) {
    auto tmp;
    tmp = *x;
    *x = *y;
    *y = tmp;
}

pdig(n) {
    auto q;
    if (q = n / 10) {
        pdig(q);
    }
    putchar(n % 10 + '0');
}

gvec 10;
flag 0;
