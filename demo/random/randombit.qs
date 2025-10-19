namespace RandomBit {

    @EntryPoint()
    operation Random(): Int {
        use q = Qubit();

        // перевод кубита в состояние суперпозиции
        H(q);

        // измерение кубита 
        let res = (M(q) == Zero) ? 0 | 1;

        Reset(q);
        
        return res;
    }
}