export function getToken(): string | null {
  return localStorage.getItem("smyslograf_token");
}

export function setToken(token: string): void {
  localStorage.setItem("smyslograf_token", token);
}

export function removeToken(): void {
  localStorage.removeItem("smyslograf_token");
}

export function isAuthenticated(): boolean {
  return !!getToken();
}
