#include <iostream>
#include "calculator.h"

int main()
{
    Calculator calc;
    std::cout << "Kyrylo: 10 + 20 = " << calc.Add(10, 20) << std::endl;
    std::cout << "Kyrylo: 10 - 20 = " << calc.Sub(10, 20) << std::endl;
    return 0;
}
