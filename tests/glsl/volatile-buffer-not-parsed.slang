// slang-10614: `volatile` is not a keyword in GLSL input either.

//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK): -allow-glsl -target glsl

// An SSBO declaration with a `volatile` memory qualifier.
volatile buffer MyBlock
//CHECK:        ^^^^^^^ unexpected token
//CHECK:        ^^^^^^^ unexpected identifier, expected ';'
{
/*CHECK:
^ unexpected token
^ unexpected '{', expected identifier
*/
    uint x;
} inputBuffer;

layout(local_size_x = 1) in;
void computeMain()
{
    inputBuffer.x = 1;
}
