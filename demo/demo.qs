// пространство имён
namespace Q_1 {

    // подключаемые пакеты
    open Microsoft.Quantum.Canon;
    open Microsoft.Quantum.Intrinsic;
    
    // главный модуль. Должен содержать аннотацию EntryPoint
    @EntryPoint()
    operation HelloQ() : Unit {

       // создание кубита и связывание его с переменной q 
       use q = Qubit() {
        Message("Hello, qubit!");
       }
    }
}