import 'dart:io';

void main(){
                                                                                           

print('digite o primeiro número: ');
int? num1 = int.parse(stdin.readLineSync()?? "0");

print('digite o segundo número: ');
int? num2 = int.parse(stdin.readLineSync()?? "0");

print('digite o terceiro número: ');
int? num3 = int.parse(stdin.readLineSync()?? "0");

int? ordem1, ordem2,ordem3;

if (num1>=num2 && num1>=num3){
    ordem1  = num1;
    if(num2>=num3){
        ordem2 = num2;
        ordem3 = num3;
    }
    else{
        ordem2 = num3;
        ordem3 = num2;
    }
}
else if (num2>=num1 && num2>=num3){
  ordem1 = num2;
  if(num1>=num3){
    ordem2 = num1;
    ordem3 = num3;
  }else{
    ordem2 = num3;
    ordem3 = num1;
  }
}else{
  ordem1 = num3;
  if(num2>=num1){
    ordem2 = num2;
    ordem3 = num1;
  }
  else{
    ordem2 = num1;
    ordem3 = num2;
  }

}
  print('a ordem de sáda é está: ${ordem1} > ${ordem2} > ${ordem3}');
}


