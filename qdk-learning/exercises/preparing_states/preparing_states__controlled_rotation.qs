namespace Kata {
    operation ControlledRotation (qs : Qubit[]) : Unit is Adj + Ctl {
        let alpha = Std.Math.PI()*0.5;

        // First solution via rotation
        Ry(alpha, qs[0]);
        Controlled Ry([qs[0]], (alpha, qs[1]))

        // Second solution via Hadamar
        //H(qs[0]);
        //Controlled H([qs[0]], qs[1]);
        //Controlled Z([qs[0]], qs[1]);

    }  
}

