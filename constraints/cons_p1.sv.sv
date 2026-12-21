/*1. Constraint Challenge — Vol 02, C04: Mutually Exclusive Feature Trio
Spec: Given rand bit encrypt, compress, debug, allow at most one of the three bits to be 1; separately require at least one optional feature (encrypt, compress, or debug) to be 1 only when premium == 1.
Deliverable: Write the constraint block + a self-checking test snippet that verifies premium == 1 never produces 3'b000, rejects a pairwise-high case (e.g., both encrypt and compress set), and explains why your implication/cardinality expression avoids unintended solver side effects*/

class cont;

rand bit encrypt;
rand bit compress;
rand bit debug;
rand bit premium;

/*  constraint c1 {premium ==1 -> encrypt ==1;}
  constraint c2 {premium ==1 -> compress ==1;}
  constraint c3 {premium ==1 -> debug ==1;}*/
constraint c1 {premium ==1 -> encrypt ==1 || compress ==1 || debug ==1;}
//this works better.

endclass

module stb;
cont c1;

//c1 = new();

initial 
begin
c1 = new();
  repeat(10)
  begin
  c1.randomize();
  $display("encrypt = %d,compress=%d ,debug=%d, premium =%d",c1.encrypt,c1.compress ,c1.debug, c1.premium);
  if(c1.premium==1)
   begin
     if(c1.encrypt ==1 || c1.compress==1 || c1.debug== 1 ||c1.premium==1 )
       $display("constraint worlked ",$time);
      else 
        $display("constrint not worked");
   end
  else
    $display("premium is not triggered to 1 and error in the constraint");
end
end
endmodule