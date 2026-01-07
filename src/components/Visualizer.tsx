import React from 'react';

const visualizerBars = [
  { bgHeight: '40%', fgHeight: '60%', shadow: false },
  { bgHeight: '60%', fgHeight: '50%', shadow: false },
  { bgHeight: '80%', fgHeight: '70%', shadow: true },
  { bgHeight: '50%', fgHeight: '80%', shadow: false },
  { bgHeight: '90%', fgHeight: '60%', shadow: true },
  { bgHeight: '45%', fgHeight: '40%', shadow: false },
  { bgHeight: '30%', fgHeight: '50%', shadow: false },
  { bgHeight: '65%', fgHeight: '30%', shadow: false },
];

const Visualizer: React.FC = () => {
  return (
    <div className="flex flex-col gap-3">
      <div className="flex justify-between items-end px-2">
        <p className="text-sm font-medium text-slate-400">Frequency Response</p>
        <div className="flex gap-2">
          <span className="size-2 rounded-full bg-green-500"></span>
          <span className="text-[10px] font-bold text-slate-400 uppercase">Live</span>
        </div>
      </div>
      <div className="h-32 w-full flex items-end justify-between gap-1 px-1">
        {visualizerBars.map((bar, index) => (
          <div key={index} className="w-full bg-primary/20 rounded-t-sm relative group" style={{ height: bar.bgHeight }}>
            <div className={`absolute bottom-0 w-full bg-primary rounded-t-sm transition-all duration-300 ${bar.shadow ? 'shadow-glow-sm' : ''}`} style={{ height: bar.fgHeight }}></div>
          </div>
        ))}
      </div>
    </div>
  );
};

export default Visualizer;
