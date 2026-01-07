import React from 'react';

const TrackInfo: React.FC = () => {
  return (
    <div className="flex items-center gap-4 bg-white dark:bg-surface-dark p-3 rounded-[24px] shadow-sm border border-slate-100 dark:border-slate-800">
      <div
        className="size-16 shrink-0 rounded-2xl bg-cover bg-center shadow-inner"
        style={{
          backgroundImage:
            'url("https://lh3.googleusercontent.com/aida-public/AB6AXuBClaeOR7l8tWJDGIG4BxgNoe4AKzMxBXoSI8SNtH_x5xc2ZEQeeFOk_2Fffaq046tc2da_mRFqM_lNWgEOS10emThhHk3Xm4iCcRorAxu6Qy2wNbs9yCHsAgoSP3wLNIgfVe3L1vWrtCNi5CSO0dBf0ZKEuJ16DG_EzLdNDZtPItsE0YdLjVxJusPUzSUvD-7sIuS5QwSKTmhYy1XSpzLHnA090hbwOINpQ8aWyP8MBUybJ0HpK4PuyT03T_SoAdumnp8NBCAlyS7A")',
        }}
      ></div>
      <div className="flex-1 min-w-0 pr-2">
        <p className="text-lg font-bold leading-tight truncate">Blinding Lights</p>
        <p className="text-slate-500 dark:text-slate-400 text-sm font-medium truncate">The Weeknd</p>
      </div>
      <div className="pr-2">
        <span className="material-symbols-outlined text-primary text-[28px] animate-pulse">graphic_eq</span>
      </div>
    </div>
  );
};

export default TrackInfo;
