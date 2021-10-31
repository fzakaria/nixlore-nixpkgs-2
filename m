From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: remove unnecessary patch
Date: Sun, 31 Oct 2021 21:04:05 +0000
Message-ID: <120760.c955791135@nixpkgs.nixlore.dev>
In-Reply-To: <120760@nixpkgs.nixlore.dev>
References: <120760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120760#issuecomment-955791135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this even a breaking change? It feels more like a bug fix and I think we can still sneak it in.

@ofborg eval
@ofborg build ncurses
