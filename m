From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: peek & peek is deprecated
Date: Mon, 07 Aug 2023 15:49:27 +0000
Message-ID: <247656.c1668130112@nixpkgs.nixlore.dev>
In-Reply-To: <247656@nixpkgs.nixlore.dev>
References: <247656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247656#issuecomment-1668130112
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try to fix the underlying problem with `gifski` first: https://github.com/NixOS/nixpkgs/pull/247700.
