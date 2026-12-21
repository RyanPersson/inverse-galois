/*
 * Arithmetic certificate for docs/sl2-17.md, using PARI/GP 2.15 or later.
 * Run gp -q -f -s 256M tests/check_sl17.gp and check the final PASS line.
 *
 * Polynomial from Table 1 of Toru Tanaka, Hexagon 2612.03555v1 (CC BY 4.0),
 * https://hexagonmath.org/2612.03555v1, in ascending order with leading 1.
 * The root labelling below is a hint. Its correctness is checked here.
 */

stem() = {
  return(Polrev([
    118301617978911729050866299987422593789097855010660815203970358621121350823771534700310049818371750926251957077578425424048119457156352972992,
    -94468177570810763466105322288653754228839502919570231087852292811324194882640989460606222809179649669743188952761174870551623177040480,
    13819934679470271376915386349301056956997716392485370984993014854454385151026976181683937147951981522528907808322981283968501344,
    879941665831150626969973744237155413530655997433627165474976978287241516342683314030845016626113040845782248490980752640,
    -171841450854303589481617441446112023696731992767252126762081641927394077051020281693324065241053675838575562059968,
    -836986860071072090415987528036931353326006948547174487116341642968340241252983079001729263882000291617120,
    174231630201312962320187029134096776422470656005944788381721323009946712808852539100488811452247712,
    238423215940750889014089652874519686787967696605252805355080112538329005059442751230197792,
    -58747867868614953037385868353003265017099108534511056991110699832620493064750023488,
    -44761563382709023997777054118453615803027027672046014726048950080195331824,
    8775854981608706287333923949041976059283399641774779345892299536232,
    5650918450704072608275466549459097972347852391966918294672,
    -616409798891535523971896407733262522238620475194368,
    -281311353902715190408996662954979026926084,
    19934531298236761007985025554389276,
    4409122843664296225904628,
    -263019379024591448,
    -2,
    1
  ]));
}

requireTest(ok, msg) = { if(!ok, error(msg)); }

checkStem(f, bound) = {
  my(a = factormod(f, 5), b = factormod(f, 13));
  requireTest(poldegree(f) == 18 && pollead(f) == 1, "wrong degree or leading coefficient");
  requireTest(polsturm(f, -bound, bound) == 18, "real-root interval");
  requireTest(a[,2] == [1,1]~ && vector(2,i,poldegree(a[i,1])) == [9,9], "mod 5");
  requireTest(b[,2] == [1,1]~ && vector(2,i,poldegree(b[i,1])) == [1,17], "mod 13");
  print("18 real roots in the interval, squarefree patterns [9,9] and [1,17]");
}

/* Each class is refined by neighbour counts in all the old classes.
 * Index i labels the vertex i-1 in F_17. Vertices 0 and 1 are fixed. */
checkStabilizer() = {
  my(cls = vector(17,i,min(i,3)), sig, types);
  for(step = 1, 3,
    sig = vector(17,i,concat([cls[i]],vector(vecmax(cls),c,
      sum(j=1,17,(cls[j]==c && kronecker(i-j,17)==1)))));
    types = Set(sig);
    cls = vector(17,i,setsearch(types,sig[i]));
    requireTest(#types == [6,9,17][step], "pair stabilizer refinement");
  );
  print("Paley graph with 0 and 1 fixed, class counts 3 -> 6 -> 9 -> 17");
}

/* Balanced products keep the modular coefficients small. */
fromRoots(z, m) = {
  my(t = #z \ 2);
  if(#z == 1, return(x - Mod(z[1],m)));
  return(fromRoots(z[1..t],m) * fromRoots(z[t+1..#z],m));
}

checkTriples(f, bound) = {
  my(p = 171713, k = 1536, m = p^k, h = (1+3*bound)^408);
  my(rs = [17867,134652,130740,168234,129736,140556,133752,67816,153215,
           53944,87370,73897,79288,55281,55297,116363,102717,16407]);
  my(hs, r, sums = List(), sets = [List(),List()], v, s, g);
  requireTest(isprime(p) && #Set(rs) == 18, "split prime or repeated root");
  requireTest(m > 410*h^2, "insufficient reconstruction modulus");
  hs = polhensellift(f,vector(18,i,x-rs[i]),p,k);
  r = vector(18,i,-polcoef(hs[i],0));
  requireTest(vector(18,i,lift(r[i])%p) == rs, "Hensel labels");
  requireTest(vector(18,i,lift(subst(f,x,r[i]))%m) == vector(18), "Hensel roots");

  /* Indices 1..17 represent 0..16, and index 18 represents infinity. */
  for(i=1,16, for(j=i+1,17, for(l=j+1,18,
    v = lift(r[i]+r[j]+r[l]) % m;
    s = kronecker((j-i)*if(l==18,1,(l-i)*(l-j)),17);
    listput(sums,v % p^2);
    listput(sets[if(s==1,1,2)],v);
  )));
  requireTest(#Set(Vec(sums)) == 816, "triple sums collide modulo p^2");
  for(i=1,2,
    requireTest(#sets[i] == 408, "triple count");
    g = centerlift(fromRoots(Vec(sets[i]),m));
    requireTest(poldegree(g) == 408 && pollead(g) == 1, "resolvent factor degree");
    requireTest(vecmax(abs(Vec(g))) <= h, "resolvent factor exceeds height bound");
  );
  print("816 distinct triple sums, both degree-408 factors pass the exact height test");
}

checkPlaces(f) = {
  my(nf = nfinit(f), d = factor(nf.disc), q, pr, ef, expected);
  requireTest(nfcertify(nf) == [], "uncertified maximal order");
  requireTest(d == [2,16;11,8;17,24;19,8;53,16;421,8;433,16;10391,8;72949,8;134023342983857,8],
    "field discriminant");
  for(i=1,matsize(d)[1],
    q = d[i,1];
    requireTest(isprime(q), "composite discriminant factor");
    pr = idealprimedec(nf,q);
    ef = vecsort(vector(#pr,j,[pr[j].e,pr[j].f]));
    expected = if(q==2 || q==17 || q==53 || q==433, [[1,1],[17,1]],
               if(q==421 || q==72949, [[1,1],[1,1],[2,4],[2,4]],
               if(q==134023342983857, [[1,1],[1,1],[2,2],[2,2],[2,2],[2,2]],
                  [[1,2],[2,1],[2,1],[2,2],[2,2],[2,2]])));
    requireTest(ef == expected, Str("unexpected ramification at ",q));
    if(ef[2][1] != 17,
      requireTest(gcd(q,2448)==1 && q%4 == if(ef[1][2]==2,3,1),
        Str("inertia/Frobenius mismatch at ",q));
    );
    print(q, "   ", ef);
  );
}

runChecks() = {
  my(f = stem(), bound = 10^9);
  checkStem(f,bound);
  checkStabilizer();
  checkTriples(f,bound);
  checkPlaces(f);
  print("PASS: SL2(17) arithmetic checks");
}
iferr(runChecks(), E, print(E); quit(1));
quit(0);
