From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: remove pointless patching
Date: Wed, 10 Nov 2021 16:30:53 +0000
Message-ID: <145357.c965516046@nixpkgs.nixlore.dev>
In-Reply-To: <145357@nixpkgs.nixlore.dev>
References: <145357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145357#issuecomment-965516046
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we missed the `patches` line in the actual default.nix. Fix incoming.
