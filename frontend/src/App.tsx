import { Switch, Route, Router as WouterRouter, useLocation } from "wouter";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { Toaster } from "sonner";
import { TooltipProvider } from "@/components/ui/tooltip";
import { useEffect, useState } from "react";

import AuthPage from "@/pages/AuthPage";
import DashboardPage from "@/pages/DashboardPage";
import EditorPage from "@/pages/EditorPage";
import NotFound from "@/pages/not-found";
import { SplashScreen } from "@/components/SplashScreen";

import { isAuthenticated } from "@/lib/auth";

const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      retry: 1,
      refetchOnWindowFocus: false,
    },
  },
});

function ProtectedRoute({ component: Component, ...rest }: any) {
  const [location, setLocation] = useLocation();

  useEffect(() => {
    if (!isAuthenticated()) {
      setLocation("/login");
    }
  }, [location, setLocation]);

  if (!isAuthenticated()) return null;

  return <Component {...rest} />;
}

function RedirectToApp() {
  const [, setLocation] = useLocation();
  useEffect(() => {
    if (isAuthenticated()) {
      setLocation("/dashboard");
    } else {
      setLocation("/login");
    }
  }, [setLocation]);
  return null;
}

function Router() {
  return (
    <Switch>
      <Route path="/" component={RedirectToApp} />
      <Route path="/login" component={AuthPage} />
      <Route path="/dashboard">
        <ProtectedRoute component={DashboardPage} />
      </Route>
      <Route path="/editor/:storageId">
        <ProtectedRoute component={EditorPage} />
      </Route>
      <Route component={NotFound} />
    </Switch>
  );
}

function App() {
  const [showSplash, setShowSplash] = useState(() => {
    if (typeof sessionStorage !== "undefined") {
      return !sessionStorage.getItem("splash_shown");
    }
    return true;
  });

  const handleSplashFinish = () => {
    sessionStorage.setItem("splash_shown", "1");
    setShowSplash(false);
  };

  return (
    <QueryClientProvider client={queryClient}>
      <TooltipProvider>
        {showSplash && <SplashScreen onFinish={handleSplashFinish} />}
        <WouterRouter>
          <Router />
        </WouterRouter>
        <Toaster position="bottom-right" richColors theme="system" />
      </TooltipProvider>
    </QueryClientProvider>
  );
}

export default App;
