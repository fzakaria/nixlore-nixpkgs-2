From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex: Permission issues if dataDir owner is somehow changed (impermanence in this case)
Date: Wed, 05 Mar 2025 21:01:42 +0000
Message-ID: <243424.c2702068202@nixpkgs.nixlore.dev>
In-Reply-To: <243424@nixpkgs.nixlore.dev>
References: <243424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243424#issuecomment-2702068202
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just stumbled upon this issue randomly.
I think the `tmpfiles` solution is standard in NixOS, and a patch adding it would likely be accepted
