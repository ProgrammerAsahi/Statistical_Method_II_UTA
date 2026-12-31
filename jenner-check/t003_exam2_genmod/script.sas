data test2_1;  input cake happy ;
cards;

28  1 
4  0  
 6  0  
25  1  
3  0  
 4  1  
38  1  
10  0  
22  0  
 2  0  
30  1  
11  1  
30  0 
 5  0  
20  1  
19  1  
 4  0  
28  1 
22  1  
 19  0  
 
 run;
 proc genmod data=test2_1 descending; 
   model happy =  cake / dist=bin link=logit;
output out=logresults p = pred_probs;  
run;

