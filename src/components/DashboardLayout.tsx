import { ReactNode } from 'react';
import DashboardBottomNav from './DashboardBottomNav';
import Footer from './Footer';

interface DashboardLayoutProps {
  children: ReactNode;
}

const DashboardLayout = ({ children }: DashboardLayoutProps) => {
  return (
    <div className="min-h-screen bg-background flex flex-col pb-24">
      {children}
      <Footer className="mt-auto" />
      <DashboardBottomNav />
    </div>
  );
};

export default DashboardLayout;
