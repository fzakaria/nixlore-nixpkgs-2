From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] gitlab: 13.0.14 -> 13.6.0
Date: Wed, 25 Nov 2020 12:46:04 +0000
Message-ID: <104587.c733685308@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587#issuecomment-733685308
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the test doesn't cover gitaly properly then, which is quite unfortunate. A different git attribute may be necessary, yes, since I imagine that's a bit of a jump for a stable branch.
