namespace SuperpositionTest {

    @EntryPoint()
    operation SuperpositionTest() : Result {
        use q = Qubit();
        H(q);                      // создаём суперпозицию (|0> → (|0> + |1>)/√2)
        let res = M(q);         // измеряем кубит
        Reset(q);                  // возвращаем кубит в исходное |0>
        
        return res;
    }
}