import 'barbaro.dart';
import 'mago.dart';
import 'boss.dart';

void main(){
  Barbaro barbaro = Barbaro('Wesley');
  Barbaro barbaro2 = Barbaro('Iván');
  Mago mago = Mago('Luis Ricardo');
  Boss boss = Boss('Lobianco');

  barbaro.socoForte(mago);
  print('${mago.vida}');

  mago.socoForte(barbaro);
  print('${barbaro.vida}');

  barbaro.furiaLoka(mago);
  print('${mago.vida}');

  mago.ataqueEmArea([barbaro, barbaro2]);
  print('${barbaro.vida} | ${barbaro2.vida}');

  boss.socoForte(mago);
  print('${mago.vida}');
}