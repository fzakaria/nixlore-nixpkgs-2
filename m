From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.92.0
Date: Sat, 14 May 2022 19:40:15 +0000
Message-ID: <172808.c1126800719@nixpkgs.nixlore.dev>
In-Reply-To: <172808@nixpkgs.nixlore.dev>
References: <172808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808#issuecomment-1126800719
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reliance on static binaries for a specific architecture for a specific operating system is not ideal, but we can rewrite the derivation to package the OCaml bits later.

It would at least be nice to support Linux ARM. This is what I am actively seeking at the moment. It seems like we're in need of someone familiar with OCaml/Dune, I've never used either and it's appearing to be not be something that can be picked up easily.
