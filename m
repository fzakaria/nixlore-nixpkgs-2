From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: fix running VM with `QEMU_NET_OPTS`
Date: Wed, 06 Oct 2021 18:37:21 +0000
Message-ID: <140753.c936872517@nixpkgs.nixlore.dev>
In-Reply-To: <140753@nixpkgs.nixlore.dev>
References: <140753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140753#issuecomment-936872517
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried all combinations and it seems to work: qemu doesn't fail immediately.  haven't tested if the forwarding is actually working, though.
