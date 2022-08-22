From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Mon, 22 Aug 2022 03:47:22 +0000
Message-ID: <170534.c1221767219@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1221767219
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbenno thanks for coming by!
I've pushed a simple update of the version as a change.
Let's see what CI says.
In the previous CI run, it was failing on running the meilisearch nixos tests (for linux). There might have been an api change that causes the test to fail. If you have a moment to run the updated version and verify it works, it would be helpful.
