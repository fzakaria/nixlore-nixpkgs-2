From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix precise dependency ignorance
Date: Thu, 14 Apr 2022 08:07:56 +0000
Message-ID: <168584.c1098827018@nixpkgs.nixlore.dev>
In-Reply-To: <168584@nixpkgs.nixlore.dev>
References: <168584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168584#issuecomment-1098827018
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there documentation somewhere explaining how these variables are passed to these scripts? Do you have an example invocation illustrating the difference?

@samuela You can find the documentation here:

https://github.com/NixOS/nixpkgs/blob/6025530db8413ff10c4fa56690aba17f141639da/doc/stdenv/stdenv.chapter.md#autopatchelfhook-setup-hook-autopatchelfhook
