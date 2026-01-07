import React from 'react';

const BottomNavBar: React.FC = () => {
  return (
    <div className="absolute bottom-0 left-0 w-full bg-white/95 dark:bg-[#101622]/95 backdrop-blur-xl border-t border-slate-200 dark:border-slate-800 pb-8 pt-4 px-6 rounded-t-[32px] shadow-[0_-10px_40px_-15px_rgba(0,0,0,0.5)] z-20">
      {/* Volume Slider */}
      <div className="flex items-center gap-4 mb-6">
        <span className="material-symbols-outlined text-slate-400 text-xl">volume_mute</span>
        <div className="flex-1 h-12 flex items-center group">
          <div className="relative w-full h-2 bg-slate-200 dark:bg-surface-dark rounded-full">
            <div className="absolute left-0 top-0 h-full w-[75%] bg-primary rounded-full"></div>
            <div className="absolute left-[75%] top-1/2 -translate-y-1/2 size-6 bg-white rounded-full shadow-lg border-2 border-primary cursor-pointer transition-transform group-hover:scale-110"></div>
          </div>
        </div>
        <span className="material-symbols-outlined text-white text-xl">volume_up</span>
      </div>
      {/* Playback Controls */}
      <div className="flex items-center justify-between px-4">
        <button className="text-slate-400 hover:text-white transition-colors">
          <span className="material-symbols-outlined text-[28px]">shuffle</span>
        </button>
        <div className="flex items-center gap-6">
          <button className="text-white hover:text-primary transition-colors">
            <span className="material-symbols-outlined text-[40px] font-variation-settings-fill">skip_previous</span>
          </button>
          <button className="flex items-center justify-center size-16 bg-primary rounded-full text-white shadow-glow hover:scale-105 active:scale-95 transition-all">
            <span className="material-symbols-outlined text-[40px] font-variation-settings-fill">pause</span>
          </button>
          <button className="text-white hover:text-primary transition-colors">
            <span className="material-symbols-outlined text-[40px] font-variation-settings-fill">skip_next</span>
          </button>
        </div>
        <button className="text-slate-400 hover:text-white transition-colors">
          <span className="material-symbols-outlined text-[28px]">repeat</span>
        </button>
      </div>
    </div>
  );
};

export default BottomNavBar;
