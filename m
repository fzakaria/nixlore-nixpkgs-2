From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: build with QT 6
Date: Sat, 06 May 2023 17:06:10 +0000
Message-ID: <230307.c1537183223@nixpkgs.nixlore.dev>
In-Reply-To: <230307@nixpkgs.nixlore.dev>
References: <230307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230307#issuecomment-1537183223
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @NixOS/darwin-maintainers is this a regression for x86_64-darwin and if yes how do we fix it?

I don't think that this is a regression, it was already broken: https://hydra.nixos.org/eval/1794647?filter=wireshark&compare=1794631&full=#tabs-still-fail
