From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Sat, 14 Aug 2021 05:29:00 +0000
Message-ID: <130882.c898828472@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-898828472
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@workflow Ah nice! Thanks so much for finding this. Might be worth contributing something to nixos-hardware with this tweak: https://github.com/NixOS/nixos-hardware/pull/291

Unfortunate that this does require an entire rebuild of the kernel... I wonder if they will allow a default setting that will do that.
