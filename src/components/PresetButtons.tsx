import React from 'react';

const PresetButtons: React.FC = () => {
  return (
    <div className="w-full overflow-x-auto no-scrollbar pt-2 pb-4">
      <div className="flex gap-3 px-1 min-w-max">
        <button className="px-6 py-2.5 bg-primary rounded-full text-white text-sm font-bold shadow-glow-sm transition-transform active:scale-95">Bass Boost</button>
        <button className="px-6 py-2.5 bg-surface-dark border border-slate-700 rounded-full text-slate-300 text-sm font-medium hover:bg-slate-800 transition-colors active:scale-95">Vocal</button>
        <button className="px-6 py-2.5 bg-surface-dark border border-slate-700 rounded-full text-slate-300 text-sm font-medium hover:bg-slate-800 transition-colors active:scale-95">Jazz</button>
        <button className="px-6 py-2.5 bg-surface-dark border border-slate-700 rounded-full text-slate-300 text-sm font-medium hover:bg-slate-800 transition-colors active:scale-95">Rock</button>
        <button className="px-6 py-2.5 bg-surface-dark border border-slate-700 rounded-full text-slate-300 text-sm font-medium hover:bg-slate-800 transition-colors active:scale-95">Custom</button>
      </div>
    </div>
  );
};

export default PresetButtons;
