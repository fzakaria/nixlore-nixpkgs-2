From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix NSS database ordering
Date: Mon, 19 Jul 2021 09:55:44 +0000
Message-ID: <130503.c882413810@nixpkgs.nixlore.dev>
In-Reply-To: <130503@nixpkgs.nixlore.dev>
References: <130503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130503#issuecomment-882413810
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good.

I applied this commit on my machine and I got:
```
hosts:     mymachines files myhostname dns
```
