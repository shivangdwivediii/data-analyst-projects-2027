"""Two-proportion z-test (two-sided), unpooled Wald CI for lift."""
import csv, math
from pathlib import Path
from collections import Counter
n=Counter(); x=Counter()
with (Path(__file__).resolve().parent/'experiment.csv').open(newline='',encoding='utf-8') as f:
    for row in csv.DictReader(f):
        n[row['variant']]+=1; x[row['variant']]+=int(row['converted'])
a,b='Control','Treatment'
p0,p1=x[a]/n[a],x[b]/n[b]
p=(x[a]+x[b])/(n[a]+n[b])
se0=math.sqrt(p*(1-p)*(1/n[a]+1/n[b])); z=(p1-p0)/se0
pvalue=math.erfc(abs(z)/math.sqrt(2))
se=math.sqrt(p0*(1-p0)/n[a]+p1*(1-p1)/n[b])
lo,hi=(p1-p0-1.96*se)*100,(p1-p0+1.96*se)*100
print(f'Control: {p0:.2%} | Treatment: {p1:.2%} | Relative lift: {(p1/p0-1):.2%}')
print(f'Z: {z:.3f} | Two-sided p: {pvalue:.5f} | 95% CI (percentage points): [{lo:.2f}, {hi:.2f}]')
print('Reject equal conversion at alpha=0.05.' if pvalue<.05 else 'Insufficient evidence to reject equal conversion at alpha=0.05.')
