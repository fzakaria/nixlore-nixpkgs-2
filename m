From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa has a huge amount of dependants
Date: Sat, 25 Feb 2023 14:06:07 +0000
Message-ID: <218232.c1445127369@nixpkgs.nixlore.dev>
In-Reply-To: <218232@nixpkgs.nixlore.dev>
References: <218232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218232#issuecomment-1445127369
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's basically what I was thinking, yes. Maybe we can just build libgbm as its own package, but that doesn't seem to be well supported upstream right now.
