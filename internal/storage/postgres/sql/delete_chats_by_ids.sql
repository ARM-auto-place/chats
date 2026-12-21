DELETE FROM chats.messages_support AS m
USING chats.support_chat_messages AS l
WHERE l.message_id = m.id AND l.support_chat_id = ANY($1::uuid[]);
