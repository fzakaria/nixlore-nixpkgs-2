From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vault: 1.5.4 -> 1.5.5
Date: Mon, 02 Nov 2020 19:05:15 +0000
Message-ID: <102402.c720666252@nixpkgs.nixlore.dev>
In-Reply-To: <102402@nixpkgs.nixlore.dev>
References: <102402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102402#issuecomment-720666252
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be `nix-build -A nixosTests.vault`.

I just ran them, and they pass on my machine (`x86_64-linux`).
