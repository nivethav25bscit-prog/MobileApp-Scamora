import React, { createContext, useContext, useEffect, useState } from 'react';
import AsyncStorage from '@react-native-async-storage/async-storage';

const USERS_STORAGE_KEY = '@scamora_users';
const SESSION_STORAGE_KEY = '@scamora_session';

const AuthContext = createContext(null);

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    const restoreSession = async () => {
      try {
        const storedSession = await AsyncStorage.getItem(SESSION_STORAGE_KEY);
        if (storedSession) {
          setUser(JSON.parse(storedSession));
        }
      } catch (error) {
        // Ignore corrupted session data
      } finally {
        setIsLoading(false);
      }
    };

    restoreSession();
  }, []);

  const register = async ({ name, email, password }) => {
    const normalizedEmail = (email || '').trim().toLowerCase();
    const trimmedName = (name || '').trim();

    if (!trimmedName || !normalizedEmail || !password) {
      return {
        success: false,
        error: 'Please complete all required registration fields.',
      };
    }

    try {
      const rawUsers = await AsyncStorage.getItem(USERS_STORAGE_KEY);
      const users = rawUsers ? JSON.parse(rawUsers) : {};

      if (users[normalizedEmail]) {
        return {
          success: false,
          error: 'An account with this email already exists.',
        };
      }

      users[normalizedEmail] = {
        name: trimmedName,
        email: normalizedEmail,
        password,
      };

      await AsyncStorage.setItem(USERS_STORAGE_KEY, JSON.stringify(users));

      const newUser = { name: trimmedName, email: normalizedEmail };
      await AsyncStorage.setItem(SESSION_STORAGE_KEY, JSON.stringify(newUser));
      setUser(newUser);

      return { success: true, user: newUser };
    } catch (error) {
      return {
        success: false,
        error: 'Registration failed. Please try again.',
      };
    }
  };

  const login = async ({ email, password, rememberMe = false }) => {
    const normalizedEmail = (email || '').trim().toLowerCase();

    if (!normalizedEmail || !password) {
      return {
        success: false,
        error: 'Email and password are required.',
      };
    }

    try {
      const rawUsers = await AsyncStorage.getItem(USERS_STORAGE_KEY);
      const users = rawUsers ? JSON.parse(rawUsers) : {};
      const record = users[normalizedEmail];

      if (!record) {
        return {
          success: false,
          error: 'No account found for this email address.',
        };
      }

      if (record.password !== password) {
        return {
          success: false,
          error: 'Incorrect password. Please try again.',
        };
      }

      const loggedInUser = {
        name: record.name,
        email: normalizedEmail,
      };

      if (rememberMe) {
        await AsyncStorage.setItem(
          SESSION_STORAGE_KEY,
          JSON.stringify(loggedInUser),
        );
      } else {
        await AsyncStorage.removeItem(SESSION_STORAGE_KEY);
      }

      setUser(loggedInUser);
      return { success: true, user: loggedInUser };
    } catch (error) {
      return {
        success: false,
        error: 'Login failed. Please try again.',
      };
    }
  };

  const logout = async () => {
    try {
      await AsyncStorage.removeItem(SESSION_STORAGE_KEY);
    } finally {
      setUser(null);
    }
  };

  return (
    <AuthContext.Provider
      value={{
        user,
        isLoading,
        isAuthenticated: Boolean(user),
        register,
        login,
        logout,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
}

export default AuthContext;
