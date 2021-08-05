From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libutp: init at unstable-2018-05-15
Date: Thu, 05 Aug 2021 08:17:20 +0000
Message-ID: <132315.c893262741@nixpkgs.nixlore.dev>
In-Reply-To: <132315@nixpkgs.nixlore.dev>
References: <132315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132315#issuecomment-893262741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can fragments even use this? It would be nice to include it in the PR.

The code looks okay other than the bot suggestion.

It would be nice to add `install` target to the `Makefile` upstream but it looks like the project is dead (no update since 2018, unmerged build system improvements).
