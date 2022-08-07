From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Sun, 07 Aug 2022 15:27:31 +0000
Message-ID: <182320.c1207431408@nixpkgs.nixlore.dev>
In-Reply-To: <182320@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#issuecomment-1207431408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this could be a replacement for stringly-typed or overloaded nulls.

How does this solution compare to tagged unions?
Tagged unions are more common in functional programming languages, so I suspect those would integrate more nicely into the language.
