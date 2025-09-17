`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.09.2025 13:04:02
// Design Name: 
// Module Name: beta_del_sumador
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


module beta_del_sumador(

 output agrupa gigante,
output  agrupa  enano,
output agrupa alineado
    );
logic [3:0] expo_diff;
always_comb 
begin 
 expo_diff = gigante.expo - enano.expo;
 alineado.fract = enano.expo >> expo_diff;
 alienado.expo = gigante.expo;
 alineado.signo = enano.singo;
 end 
 
    
    
endmodule
