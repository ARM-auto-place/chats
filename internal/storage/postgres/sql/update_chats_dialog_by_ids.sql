UPDATE chats.support_chat SET dialog_started_at = NULL, bot_active = true WHERE id = ANY($1::uuid[]);
