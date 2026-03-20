import { useEffect } from "react";
import { useLocalStorage } from "usehooks-ts";

export function useTheme() {
  const [theme, setTheme] = useLocalStorage<"light" | "dark">("smyslograf_theme", "light");

  useEffect(() => {
    const root = window.document.documentElement;
    if (theme === "dark") {
      root.classList.add("dark");
    } else {
      root.classList.remove("dark");
    }
  }, [theme]);

  const toggleTheme = () => setTheme((prev) => (prev === "light" ? "dark" : "light"));

  return { theme, toggleTheme };
}
