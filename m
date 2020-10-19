From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] routinator: 0.7.1 -> 0.8.0
Date: Mon, 19 Oct 2020 13:20:11 +0000
Message-ID: <101066.c712151390@nixpkgs.nixlore.dev>
In-Reply-To: <101066@nixpkgs.nixlore.dev>
References: <101066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101066#issuecomment-712151390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking from your local master branch only works as long as the commits go in fast-forward, that's why we usually wait with creating the stable port until it has hit upstream master.

Result of `nixpkgs-review pr 101066` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- routinator
