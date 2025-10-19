namespace Teleport {
    
    import Std.Diagnostics.DumpMachine;

    @EntryPoint()
    operation Main() : Unit {
        let divider = "--------------------------";

        use (qAlice, qBob) = (Qubit(), Qubit());
        
        DumpMachine();
        Message(divider);

        Entangle(qAlice, qBob);
        DumpMachine();

        use qMessage = Qubit() {
            Message("Hello from Alice");

            SendMessage(qAlice, qMessage);

            Message(divider);
            DumpMachine();

            Reset(qAlice);
            Reset(qBob);
            Reset(qMessage);
        }
    }

    operation Entangle(qAlice : Qubit, qBob : Qubit) : Unit {
        H(qAlice);
        CNOT(qAlice, qBob);
    }

    operation SendMessage(qAlice : Qubit, qMessage : Qubit) : (Bool, Bool) {
        CNOT(qMessage, qAlice);
        H(qMessage);
    
        return (M(qMessage) == One, M(qAlice) == One);
    }
}