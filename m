From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Sat, 11 Sep 2021 10:51:07 +0000
Message-ID: <135789.c917385764@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-917385764
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me.
> I might be inclined to remove the comments at the top of 7.nix and 8.nix, though. I don't mind stuff pointing at my repo, but I'll be deleting my package if nixpkgs gets an official one.

What do you think it's better @buckley310 ?

- Remove entirely the "based on" comments
- Change the URL to a permalink, that will work even if you delete the package on your repo. It will keep working unless you force push before that commit or delete the repo.
