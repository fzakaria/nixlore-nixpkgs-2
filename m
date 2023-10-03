From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable tests on aarch64 musl
Date: Tue, 03 Oct 2023 19:51:26 +0000
Message-ID: <258689.c1745626391@nixpkgs.nixlore.dev>
In-Reply-To: <258689@nixpkgs.nixlore.dev>
References: <258689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258689#issuecomment-1745626391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the best thing to do about x86_64 cross is — I think maybe I'd prefer to leave that and hope somebody actually tries to debug it at some point, because for that we don't have an excuse (of old bootstrap tools).
