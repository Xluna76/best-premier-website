$content = Get-Content -Path services.html -Raw

$replacement = @'
    const ServicesApp = () => {
      const [isVisible, setIsVisible] = useState(false);
      const headerRef = useRef(null);

      useEffect(() => {
        const obs = new IntersectionObserver(([e]) => { if (e.isIntersecting) setIsVisible(true); }, { threshold: 0.1 });
        if (headerRef.current) obs.observe(headerRef.current);
        return () => obs.disconnect();
      }, []);

      return (
        <section className="py-24 bg-slate-900 border-t border-slate-800">
          <div className="container mx-auto px-4 sm:px-6 relative">
            <div ref={headerRef} className="mb-24 text-center max-w-4xl mx-auto">
               <p className={`text-brand-accent font-bold uppercase tracking-[0.4em] text-sm mb-4 transition-all duration-700 ${isVisible ? 'opacity-100' : 'opacity-0'}`}>Capabilities</p>
               <h1 className={`text-5xl md:text-7xl font-black text-white mb-6 uppercase transition-all duration-1000 ${isVisible ? 'opacity-100 tracking-tighter' : 'opacity-0 tracking-[0.3em]'}`}>
                 Built For Volume.
               </h1>
               <div className={`w-24 h-1 bg-brand-accent mx-auto transition-all duration-1000 delay-500 ${isVisible ? 'w-24' : 'w-0'}`}></div>
               <p className={`text-slate-400 text-xl mt-8 leading-relaxed transition-all duration-700 delay-300 ${isVisible ? 'opacity-100' : 'opacity-0'}`}>
                 From border crossing to your dock door, every service we offer is engineered to protect freshness, reduce cost, and eliminate friction points.
               </p>
            </div>

            <div className="relative max-w-5xl mx-auto space-y-[30vh] pb-[40vh]">
               {SERVICES.map((srv, index) => {
                 const stickyTop = `calc(6rem + ${index * 1.5}rem)`; 
                 return (
                   <div 
                     key={srv.id} 
                     className="sticky z-10 w-full bg-slate-800 rounded-3xl shadow-[0_-10px_30px_rgba(0,0,0,0.3)] p-8 md:p-16 border-t-[6px] border-brand-accent flex flex-col md:flex-row gap-8 md:gap-16 items-center"
                     style={{ top: stickyTop }}
                   >
                      <div className="md:w-1/3 shrink-0 flex flex-col items-center justify-center bg-slate-900 rounded-2xl p-10 border border-slate-700 hover:scale-105 transition-transform duration-500 text-brand-accent">
                        <span className="text-8xl mb-6 filter drop-shadow-lg">{srv.icon}</span>
                        <div className="font-black text-slate-800 text-6xl uppercase tracking-tighter">0{index + 1}</div>
                      </div>
                      <div className="md:w-2/3">
                        <h2 className="text-3xl md:text-5xl font-black text-white mb-6 leading-tight">{srv.title}</h2>
                        <div className="h-1 w-20 bg-brand-accent mb-8"></div>
                        <p className="text-xl text-slate-300 leading-relaxed font-light">{srv.content}</p>
                      </div>
                   </div>
                 );
               })}
            </div>
            
          </div>
        </section>
      );
    }

    const Footer = () => (
'@

$newContent = $content -replace '(?s)    const ServicesApp = \(\) => \{.*?    const Footer = \(\) => \(', $replacement

[IO.File]::WriteAllText("services.html", $newContent, [System.Text.Encoding]::UTF8)
