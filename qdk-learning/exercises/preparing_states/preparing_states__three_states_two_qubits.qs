namespace Kata {
    import Std.Math.*;
    operation ThreeStates_TwoQubits (qs : Qubit[]) : Unit {
        
        let alpha = 2.0*ArcCos(1.0/Sqrt(3.0));
        let pi_half = PI()*0.5;

        Ry(alpha, qs[0]);
        Controlled Ry([qs[0]], (pi_half, qs[1]));
        CNOT(qs[1], qs[0]);

    }  
}

