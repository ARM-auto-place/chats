WITH msg AS (
    INSERT INTO chats.messages_support (sender_id, client_msg_id, text, is_system)
    VALUES ($2, $3, $4, $5)
    RETURNING id, sender_id, text, sent_at, is_system
), link AS (
    INSERT INTO chats.support_chat_messages (support_chat_id, message_id, recipient_id)
    SELECT c.id, m.id, CASE WHEN m.sender_id = c.user_id
        THEN COALESCE(c.support_user_id, '00000000-0000-0000-0000-000000000001'::uuid)
        ELSE c.user_id END
    FROM chats.support_chat c CROSS JOIN msg m
    WHERE c.id = $1
    RETURNING support_chat_id, message_id
)
SELECT m.id, l.support_chat_id, m.sender_id, m.text, m.sent_at, m.is_system
FROM msg m JOIN link l ON l.message_id = m.id;
