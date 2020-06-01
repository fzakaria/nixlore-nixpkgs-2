From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra-unstable-2020-04-16 is broken on 20.03
Date: Mon, 01 Jun 2020 12:53:50 +0000
Message-ID: <89305.c636844476@nixpkgs.nixlore.dev>
In-Reply-To: <89305@nixpkgs.nixlore.dev>
References: <89305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89305#issuecomment-636844476
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a problem that we have to use unstable Nix to keep Hydra building atm. But that's a good reason to backport #89297  IMHO.
