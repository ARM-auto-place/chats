UPDATE chats.support_chat SET last_read_at = now() WHERE id = $1;
