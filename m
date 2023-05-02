From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: upgrade to 1.2.0
Date: Tue, 02 May 2023 23:39:04 +0000
Message-ID: <229458.c1532282829@nixpkgs.nixlore.dev>
In-Reply-To: <229458@nixpkgs.nixlore.dev>
References: <229458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229458#issuecomment-1532282829
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the change of branch -- it does rebuild quite a few things... pahole->kernel, systemd->tons of stuff...

Yes, it looks fully compatible to me. There's also a handful of bugfixes so I think we might as well upgrade.
