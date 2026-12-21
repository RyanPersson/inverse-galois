\\ Exact checks for docs/hecke.md. Use gp -q -f -s 256M tests/check_hecke.gp.
\\ No Galois attachment theorem is implemented here.
checkOperators(t, u, g) = {
  if(charpoly(t,y) != (y+1)*g, error("unexpected T2 polynomial"));
  if(10*u != 36*matid(7)+4*t-105*t^2-4*t^3+58*t^4+2*t^5-7*t^6,
    error("T5 identity failed"));
}

checkProjective(a, ell, expected) = {
  my(m = [a,-ell;1,0], u = m);
  if(a^2 == 4*ell, error("repeated root"));
  for(i = 1, expected,
    if(u[1,2] == 0 && u[2,1] == 0 && u[1,1] == u[2,2],
      if(i != expected, error("smaller projective order"));
      print("Level 83, prime ",ell,", projective order ",i);
      return());
    u = u*m);
  error("wrong projective order");
}

check83() = {
  my(g = y^6-y^5-9*y^4+7*y^3+20*y^2-12*y-8, h = Mod(1,3)*g);
  my(s = mfinit([83,2],0), m = msinit(83,2,1), c = mscuspidal(m));
  my(r, b);
  if(mfdim(s) != 7 || !polisirreducible(h), error("expected a sextic factor modulo 3"));
  checkOperators(mfheckemat(s,2), mfheckemat(s,5), g);
  checkOperators(mshecke(m,2,c), mshecke(m,5,c), g);
  r = Mod(Mod(1,3)*y, h);
  b = (36+4*r-105*r^2-4*r^3+58*r^4+2*r^5-7*r^6)/10;
  if(b != r^5+r^4+2*r^2+r+1, error("wrong trace at 5"));
  checkProjective(r, 2, 365);
  checkProjective(b, 5, 364);
}

\\ Tests of the level-88 Table 2 entries only, conditional on the stated input.
check88(p, z, ell, x, y0, expected) = {
  my(a = (x+y0*z)/ell, b = (x-y0*z)/ell, m = [a,-b,1;1,0,0;0,1,0]);
  if(z^2 != -7 || a^2*b^2-4*(a^3+b^3)+18*a*b-27 == 0, error("invalid cubic"));
  if(m^expected != matid(3), error("order does not divide expected value"));
  fordiv(expected, d, if(d < expected && m^d == matid(3), error("smaller order")));
  print("Level 88, characteristic ",p,", prime ",ell,", matrix order ",expected);
}

\\ Possible subgroup indices given orders 157 and 56 in SU(3,13).
checkIndices() = {
  my(q = 13, size = q^3*(q^3+1)*(q^2-1), indices = []);
  if(gcd(q^4+q^2+1,q^3+1) != 157, error("centralizer bound"));
  fordiv(size/(157*56), i,
    fordiv(3, e,
      my(n = size/(i*157*e));
      if(denominator(n) == 1 && n%157 == 1, indices = concat(indices,i))));
  if(vecsort(indices) != [1,3], error("unexpected indices"));
}

runChecks() = {
  my(s = Mod(2,11), t = Mod(Mod(1,13)*w,w^2+7));
  check83();
  check88(11,s,3,-1,1,120);
  check88(11,s,5,-4,-2,133);
  check88(13,t,3,-1,1,157);
  check88(13,t,7,1,-2,56);
  checkIndices();
  print("PASS: Hecke arithmetic checks");
}
iferr(runChecks(), E, print(E); quit(1));
quit(0);
