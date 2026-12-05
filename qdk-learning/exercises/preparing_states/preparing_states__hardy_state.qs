namespace Kata {
    import Std.Math.*;

    operation Hardy_State (qs : Qubit[]) : Unit {
        
        let alpha = 2.0*ArcCos(1.0/Sqrt(3.0));
        let pi_half = PI()*0.5;
        let betta = 2.0*ArcCos(Sqrt(3.0) / 2.0);

        Ry(betta, qs[0]);
        Controlled Ry([qs[0]], (alpha, qs[1]));
        Controlled Ry([qs[1]], (pi_half, qs[0]));
        Z(qs[1]);
        CZ(qs[1], qs[0]);

    }
}
