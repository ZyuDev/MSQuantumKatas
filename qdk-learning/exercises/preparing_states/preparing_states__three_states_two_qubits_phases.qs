namespace Kata {
    import Std.Math.*;

    operation ThreeStates_TwoQubits_Phases(qs : Qubit[]) : Unit {
        
        let alpha = 2.0*ArcCos(1.0/Sqrt(3.0));
        let pi_half = PI()*0.5;
        let betta = 2.0*PI() / 3.0;

        Ry(alpha, qs[0]);
        Controlled Ry([qs[0]], (pi_half, qs[1]));
        CNOT(qs[1], qs[0]);
        R1(betta, qs[0]);
        R1(betta, qs[1]);
        R1(betta, qs[0]);

    }

    // You might find this helper operation from an earlier task useful.
   // operation ThreeStates_TwoQubits(qs : Qubit[]) : Unit is Adj {
   //     let theta = ArcSin(1.0 / Sqrt(3.0));
   //     Ry(2.0 * theta, qs[0]);
   //     ApplyControlledOnInt(0, H, [qs[0]], qs[1]);
   // }
}
