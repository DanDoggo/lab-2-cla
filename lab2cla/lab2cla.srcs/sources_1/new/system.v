
module system(
   input wire [3:0] btn, // The 4 buttons
   output wire [3:0] led, // The 4 regular LEDs
   output wire led4_r,      // The red part of LD4
   output wire led5_r       // The red part of LD5
);

   wire [31:0] sum;
   
   // Instantiate the cla
   cla cla_inst(
     .a(32'd26),
     .b({28'b0, btn[3:0]}), // Use the 4-bit button input
     .cin(1'b0), 
     .sum(sum)
   );
   
   // Assign the lower 6 bits of the sum to the 6 LEDs
   assign led[0] = sum[0];
   assign led[1] = sum[1];
   assign led[2] = sum[2];
   assign led[3] = sum[3];
   assign led4_r = sum[4];
   assign led5_r = sum[5];
   
endmodule