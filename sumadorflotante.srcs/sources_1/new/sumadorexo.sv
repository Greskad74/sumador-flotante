`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.09.2025 14:10:41
// Design Name: 
// Module Name: sumadorexo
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
module sumadorexo(
input agrupa gigante,
input agrupa enano,
output logic [8:0] suma
    );
    assign  suma = (gigante.signo == enano.signo) ? {1'b0, gigante.fract} + { 1'b0, enano.fract} : {1'b0, gigante.fract} - { 1'b0, enano.fract};
    
endmodule
