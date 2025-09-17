`timescale 1ns / 1ps
import  sumador::agrupa;
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.09.2025 12:44:36
// Design Name: 
// Module Name: suma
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


module suma(
input agrupa a,
input agrupa b,
output  agrupa grande,
output  agrupa chico );
    
    assign  grande = ( {a.expo, a.fract  } >= {b.expo, b.fract}) ? a: b;
    assign  chico = ({ a.expo, a.fract  } < {b.expo, b.fract } ) ? a: b; 
    
endmodule
