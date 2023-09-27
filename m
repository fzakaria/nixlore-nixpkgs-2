From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix filters too much (Doesn't play nice with hpack yaml includes or local subpaths)
Date: Wed, 27 Sep 2023 22:45:02 +0000
Message-ID: <256769.c1738204086@nixpkgs.nixlore.dev>
In-Reply-To: <256769@nixpkgs.nixlore.dev>
References: <256769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256769#issuecomment-1738204086
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/ramirez7/bug-repros/-/merge_requests/1

^ I've reproduced the bug here. I also have confirmed my fix works. I'll cut a PR.
