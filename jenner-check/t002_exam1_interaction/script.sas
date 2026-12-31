data exam1_2; 
input happiness Species_type  friendliness;
cards;
298.23638 0 96           
231.16251 0 80
14.15864  0 3
50.12867  0 21
253.96892 0 88
184.35510 0 61
24.50074  0 5
232.55216 0 74
220.32636 0 69
103.07630 0 32
104.81174 1 70         
142.79180 1 92
39.94318  1 28
128.49270 1 88
45.82965  1 24
45.19918  1 43
90.41957  1 66
108.60305 1 79
155.99189 1 99
125.80531 1 85
 ;
 run;
data new_exam1_2;
set exam1_2; product = Species_type*friendliness; 
RUN;

proc reg data=new_exam1_2;
model happiness = friendliness Species_type product;
output out=results_int p=predicted_happiness;
RUN;
quit;
proc reg data=new_exam1_2;
model product= friendliness Species_type;
run;
