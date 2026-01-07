import React from 'react';

const Header: React.FC = () => {
  return (
    <header className="flex items-center justify-between p-6 pb-2 z-10">
      <button className="text-slate-500 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white transition-colors">
        <span className="material-symbols-outlined text-[28px]">settings</span>
      </button>
      <div className="flex flex-col items-center">
        <h2 className="text-lg font-bold leading-tight tracking-tight">Equalizer</h2>
        <span className="text-[10px] uppercase tracking-widest text-primary font-bold">AirPods Pro</span>
      </div>
      <button className="flex items-center gap-1 text-slate-500 dark:text-slate-400">
        <span className="material-symbols-outlined text-[24px]">bluetooth_connected</span>
        <span className="text-xs font-bold">85%</span>
      </button>
    </header>
  );
};

export default Header;
