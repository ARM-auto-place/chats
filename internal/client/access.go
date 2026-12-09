package client

import (
	"context"

	"github.com/google/uuid"
)

// AccessClient is implemented by access's generated internal API client.
type AccessClient interface {
	GetRole(ctx context.Context, userID uuid.UUID) (role string, err error)
}
