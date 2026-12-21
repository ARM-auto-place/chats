INSERT INTO chats.support_chat (user_id)
VALUES ($1)
ON CONFLICT (user_id) DO UPDATE SET
    user_id = EXCLUDED.user_id
RETURNING id, user_id, last_read_at, dialog_started_at, bot_active, created_at;
