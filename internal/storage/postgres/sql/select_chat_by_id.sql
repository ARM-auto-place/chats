SELECT
    id,
    user_id,
    last_read_at,
    dialog_started_at,
    bot_active,
    created_at
FROM chats.support_chat
WHERE id=$1;
