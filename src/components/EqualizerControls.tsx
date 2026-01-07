import React from 'react';

const eqBands = [
  { db: '+3dB', hz: '60Hz', height: '65%' },
  { db: '-2dB', hz: '230Hz', height: '40%' },
  { db: '0dB', hz: '910Hz', height: '50%' },
  { db: '+5dB', hz: '4kHz', height: '75%' },
  { db: '+1dB', hz: '14kHz', height: '55%' },
];

const EqualizerControls: React.FC = () => {
  return (
    <div className="grid grid-cols-5 gap-3 h-56 items-center justify-items-center mt-2">
      {eqBands.map((band, index) => (
        <div key={index} className="h-full flex flex-col items-center gap-3 w-full group cursor-pointer">
          <div className="relative flex-1 w-2 bg-slate-200 dark:bg-surface-dark rounded-full overflow-hidden">
            {band.db === '0dB' && <div className="absolute top-1/2 w-full h-0.5 bg-slate-700/50"></div>}
            <div className="absolute bottom-0 w-full bg-primary rounded-full" style={{ height: band.height }}></div>
            <div className="absolute left-1/2 -translate-x-1/2 translate-y-1/2 size-5 bg-white rounded-full shadow-glow range-slider-thumb border-2 border-primary z-10 transition-transform group-hover:scale-110" style={{ bottom: band.height }}></div>
          </div>
          <div className="flex flex-col items-center gap-0.5">
            <span className={`text-xs font-bold ${band.db.startsWith('-') ? 'text-slate-400' : 'text-white'}`}>{band.db}</span>
            <span className="text-[10px] text-slate-500 font-medium">{band.hz}</span>
          </div>
        </div>
      ))}
    </div>
  );
};

export default EqualizerControls;
