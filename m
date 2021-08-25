From: "shinzui" <shinzui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wal2json
Date: Wed, 25 Aug 2021 22:07:22 +0000
Message-ID: <134452.c905908788@nixpkgs.nixlore.dev>
In-Reply-To: <134452@nixpkgs.nixlore.dev>
References: <134452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134452#issuecomment-905908788
X-GitHub-Login: shinzui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using it in an event-driven architecture to publish events to GCP pubsub. JSON is easier to parse for my use case since I am using it in the application, and not just for replication.
