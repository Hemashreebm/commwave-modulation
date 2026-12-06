import numpy as np
import matplotlib.pyplot as plt
s=np.loadtxt("examples/channel.csv",delimiter=",")
f,am,ask,psk=np.loadtxt("examples/spectra.csv",delimiter=",").T
fig,(a,b)=plt.subplots(1,2,figsize=(10,4))
for col,name in [(3,"ASK"),(4,"BPSK")]:
    nonzero=s[:,col]>0
    a.semilogy(s[nonzero,0],s[nonzero,col],"o-",label=name)
    if any(~nonzero):
        a.scatter(s[~nonzero,0],1/s[~nonzero,6],marker="v",label=name+" zero errors (1/N marker)")
a.set(xlabel="Sample SNR (dB)",ylabel="Observed bit error fraction");a.legend(fontsize=8)
for p,name in [(ask,"ASK"),(psk,"BPSK"),(am,"AM")]:
    b.plot(f/1000,10*np.log10(np.maximum(p/p.max(),1e-10)),label=name,alpha=.75)
b.set(xlabel="Frequency (kHz)",ylabel="Power per bin (dB re peak)",ylim=(-85,3));b.legend()
fig.tight_layout();fig.savefig("examples/channel.png",dpi=150)
