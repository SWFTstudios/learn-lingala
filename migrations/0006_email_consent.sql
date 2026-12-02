-- Explicit permission to email a learner. Nothing optional is sent (word of the day, news,
-- email reminders) until the learner has allowed it in Profile → Email & reminders.
-- Idempotent (also run by the Worker).

CREATE TABLE IF NOT EXISTS email_consent (
  user_id TEXT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  granted_at INTEGER NOT NULL
);

-- Anyone who already switched on an email option before this existed had opted in on purpose.
INSERT OR IGNORE INTO email_consent (user_id, granted_at)
  SELECT user_id, CAST(strftime('%s', 'now') AS INTEGER) * 1000 FROM notify_prefs
   WHERE wotd_email = 1 OR news_email = 1 OR remind_channel = 'email';
