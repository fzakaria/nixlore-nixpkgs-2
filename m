From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: missing packages binary cache
Date: Sun, 22 Nov 2020 21:40:14 +0000
Message-ID: <104550.c731851437@nixpkgs.nixlore.dev>
In-Reply-To: <104550@nixpkgs.nixlore.dev>
References: <104550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104550#issuecomment-731851437
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happened to all the builders we had before?

It is my understanding we have get the builder depending on availability/pricing.

> Is this why the stdenvBootstrapTools.aarch64-linux jobs are backlogged?

Yes. This is now becoming a channel blocker.
