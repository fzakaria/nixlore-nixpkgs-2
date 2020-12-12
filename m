From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: add reload command
Date: Sat, 12 Dec 2020 09:41:57 +0000
Message-ID: <106715.c743730950@nixpkgs.nixlore.dev>
In-Reply-To: <106715@nixpkgs.nixlore.dev>
References: <106715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106715#issuecomment-743730950
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already thought about just dropping tinc classic:

- it does not has a maintainer
- we no longer use it in the module by default
- I don't test it, while I test tinc-pre on many hosts
