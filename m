From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero{,-gui}: 0.17.2.3 -> 0.17.3.0
Date: Fri, 10 Dec 2021 21:18:56 +0000
Message-ID: <150126.c991300588@nixpkgs.nixlore.dev>
In-Reply-To: <150126@nixpkgs.nixlore.dev>
References: <150126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150126#issuecomment-991300588
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't backport the rename because it changes a top-level attribute and end-users don't benefit from this in any way.

I'm not sure what's the backport policy in this case.
