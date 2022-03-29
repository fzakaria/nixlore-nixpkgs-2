From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Tue, 29 Mar 2022 21:03:57 +0000
Message-ID: <133310.c1082371603@nixpkgs.nixlore.dev>
In-Reply-To: <133310@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#issuecomment-1082371603
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from bb010g's message of March 29, 2022 2:04 pm:
> @ehmry What sorts of broken? This all worked fine during my tests before opening the PR.

I don't understand Smalltalk yet so I'm getting version mismatches from the VM being too new or too old.

For now I'm running a patched binary from the alpha release: https://git.syndicate-lang.org/ehmry/syndicate-flake/src/commit/cecebbc118547c13faaab197b062adf83eb85c1f/squeak/default.nix
