import React, { createContext, useContext, useEffect, useState } from 'react';
import AsyncStorage from '@react-native-async-storage/async-storage';

const BOOKMARKS_STORAGE_KEY = '@scamora_bookmarks';

const BookmarksContext = createContext(null);

export function BookmarksProvider({ children }) {
  const [bookmarks, setBookmarks] = useState([]);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    const loadBookmarks = async () => {
      try {
        const stored = await AsyncStorage.getItem(BOOKMARKS_STORAGE_KEY);
        if (stored) {
          setBookmarks(JSON.parse(stored));
        }
      } catch (error) {
        // Ignore corrupted bookmark storage
      } finally {
        setIsLoading(false);
      }
    };

    loadBookmarks();
  }, []);

  const persistBookmarks = async (nextBookmarks) => {
    setBookmarks(nextBookmarks);
    await AsyncStorage.setItem(
      BOOKMARKS_STORAGE_KEY,
      JSON.stringify(nextBookmarks),
    );
  };

  const isBookmarked = (id) => bookmarks.some((item) => item.id === id);

  const toggleBookmark = async (item) => {
    const exists = bookmarks.some((entry) => entry.id === item.id);
    const next = exists
      ? bookmarks.filter((entry) => entry.id !== item.id)
      : [item, ...bookmarks];
    await persistBookmarks(next);
  };

  const removeBookmark = async (id) => {
    const next = bookmarks.filter((entry) => entry.id !== id);
    await persistBookmarks(next);
  };

  return (
    <BookmarksContext.Provider
      value={{
        bookmarks,
        isLoading,
        isBookmarked,
        toggleBookmark,
        removeBookmark,
      }}
    >
      {children}
    </BookmarksContext.Provider>
  );
}

export function useBookmarks() {
  const context = useContext(BookmarksContext);
  if (!context) {
    throw new Error('useBookmarks must be used within a BookmarksProvider');
  }
  return context;
}

export default BookmarksContext;
