`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.09.2025 21:39:31
// Design Name: 
// Module Name: normalizado
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

import sumador::agrupa;

module normalizado(
input logic carry_out,
    input agrupa unnormalized,
    output agrupa normalized  );

    logic [2:0] lead_zeros;
    // leading zeros not incluiding the carry out
    Zeros lead_zeros_unit(.number(unnormalized.fract),.lead0s(lead_zeros));

    always_comb
    begin
        if(carry_out) // with carry out, shift frac to the right
            begin
                normalized.expo = unnormalized.expo + 1;
                normalized.fract = {1'b1, unnormalized.fract[7:1]};
            end else if(lead_zeros > unnormalized.expo)
            begin
                normalized.expo = 0; // set to zero
                normalized.fract = 0;
            end else
            begin
                normalized.expo = unnormalized.expo - lead_zeros;
                normalized.fract = unnormalized.fract << lead_zeros; // shift significand accoding to leading 0
            end
        normalized.signo = unnormalized.signo;
    end
endmodule