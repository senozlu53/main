import React from 'react';
import Header from './components/Header';
import TrackInfo from './components/TrackInfo';
import Visualizer from './components/Visualizer';
import EqualizerControls from './components/EqualizerControls';
import PresetButtons from './components/PresetButtons';
import BottomNavBar from './components/BottomNavBar';

const App: React.FC = () => {
  return (
    <div className="relative flex h-full min-h-screen w-full flex-col max-w-md mx-auto shadow-2xl overflow-hidden bg-background-light dark:bg-background-dark">
      <Header />
      <main className="flex-1 flex flex-col gap-6 p-6 overflow-y-auto no-scrollbar pb-32">
        <TrackInfo />
        <Visualizer />
        <EqualizerControls />
        <PresetButtons />
        <div className="h-24"></div>
      </main>
      <BottomNavBar />
    </div>
  );
};

export default App;
