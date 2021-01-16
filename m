From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.20.1 -> 0.21.0 + allow build without wallet
Date: Sat, 16 Jan 2021 20:12:16 +0000
Message-ID: <106837.c761625391@nixpkgs.nixlore.dev>
In-Reply-To: <106837@nixpkgs.nixlore.dev>
References: <106837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106837#issuecomment-761625391
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we should add `? null` to the `db48` and `sqlite` parameters. In practice it probably doesn't matter whether we do or not.

I don't see that as necessary.
