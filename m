From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: fix build when sandboxing is disabled on x86_64-darwin
Date: Wed, 16 Nov 2022 03:22:17 +0000
Message-ID: <201095.c1316261476@nixpkgs.nixlore.dev>
In-Reply-To: <201095@nixpkgs.nixlore.dev>
References: <201095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201095#issuecomment-1316261476
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm definitely out of my depth here but would it make sense to merge this as is and see what happens on hydra, in case the ofborg fails are not going to happen there?

I wish I understood why OfBorg was failing in one case but not the other. I’m fine with merging and seeing what happens, though I suppose that’s not exactly a great practice.
