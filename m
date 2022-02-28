From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Mon, 28 Feb 2022 08:35:18 +0000
Message-ID: <160410.c1054013497@nixpkgs.nixlore.dev>
In-Reply-To: <160410@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#issuecomment-1054013497
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth @NixOS/podman
> 
> Are we okay with removing the `dnsname` module if we can replace it with an equivalent that uses `netavark`?

Yes, let's take that path.
