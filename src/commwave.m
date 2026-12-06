function r = commwave()
  rng(731,'twister');
  fs=16000; K=16; fc=4000; N=32768;
  bits = rand(1,N)>0.5;
  carrier = sqrt(2)*cos(2*pi*fc*(0:K-1)'/fs);
  ask = carrier*(sqrt(2)*bits); psk = carrier*(2*bits-1);
  r.clean = [sum((mean(ask.*carrier,1)>1/sqrt(2))~=bits), ...
             sum((mean(psk.*carrier,1)>0)~=bits)];
  noise = randn(K,N);
  snr = [-14 -10 -6 -2 2]; B=3000;
  r.series=zeros(length(snr),7);
  for j=1:length(snr)
    g=10^(snr(j)/10);
    % Unit expected signal power in both schemes. Same noise realization.
    ra=ask+noise/sqrt(g); rp=psk+noise/sqrt(g);
    ea=sum((mean(ra.*carrier,1)>1/sqrt(2))~=bits);
    ep=sum((mean(rp.*carrier,1)>0)~=bits);
    r.series(j,:)=[snr(j),ea,ep,ea/N,ep/N,B*log2(1+g),N];
  end
  t=(0:fs-1)'/fs; msg=cos(2*pi*100*t);
  am=(1+0.6*msg).*cos(2*pi*fc*t);
  mixed=fft(2*am.*cos(2*pi*fc*t));
  hz=(0:fs-1)'; mixed(hz>250 & hz<fs-250)=0;
  recovered=(real(ifft(mixed))-1)/0.6;
  r.am_error=sqrt(mean((msg-recovered).^2));
  % Use an integer number of symbols and positive-frequency energy quantiles.
  count=1024*K; f=(0:count/2)'*fs/count;
  wa=ask(:,1:1024); wp=psk(:,1:1024);
  spectrum=@(samples) abs(fft(samples(:),count)/count).^2;
  sa=spectrum(wa);sp=spectrum(wp);sm=spectrum([am;zeros(count-fs,1)]);
  r.spectra=[f,sm(1:length(f)),sa(1:length(f)),sp(1:length(f))];
  r.bw=zeros(1,3);
  for j=1:3
    energy=cumsum(r.spectra(:,j+1)); energy=energy/energy(end);
    r.bw(j)=f(find(energy>=0.995,1))-f(find(energy>=0.005,1));
  end
  r.am=[t(1:320),msg(1:320),am(1:320),recovered(1:320)];
end
