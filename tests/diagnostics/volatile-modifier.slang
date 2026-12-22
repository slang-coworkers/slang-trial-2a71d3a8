// slang-10614: `volatile` is not a keyword in Slang.

// Every use of `volatile` produces an ordinary parse or name-resolution
// diagnostic; none reaches semantic checking as a type modifier.

//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// Type position.
typedef volatile int T;
//CHECK:             ^ declaration does not declare anything

// Parameter.
void foo(volatile int x) {}
//CHECK:              ^ unexpected token
//CHECK:              ^ unexpected identifier, expected ','

// Struct field.
struct S { volatile int f; };
//CHECK:                ^ unexpected token
//CHECK:                ^ unexpected identifier, expected ';'
//CHECK:                ^ declaration does not declare anything

// Global variable.
volatile int g = 1;
//CHECK:     ^ unexpected token
//CHECK:     ^ unexpected identifier, expected ';'
//CHECK:       ^ unexpected token
//CHECK:       ^ unexpected '=', expected identifier
