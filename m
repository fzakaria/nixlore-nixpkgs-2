From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Sun, 04 Sep 2022 22:21:01 +0000
Message-ID: <179088.c1236425528@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1236425528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 0.12 is the first "trusted" again. Our derivation currently checks if the version is lower than (similar thing like for broken packages).

So we can remove it because it is now always version 0.12.0 or above.

> Thats actually strange, at least for me github does not show that as a difference

It doesn't. I just expanded the diff down to look at the other parts.
