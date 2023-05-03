From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:55:10 +0000
Message-ID: <229551.c1533855431@nixpkgs.nixlore.dev>
In-Reply-To: <229551@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#issuecomment-1533855431
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That package does look a bit tidier. I will attempt to redo this package following that pattern, and for heroic as well if that works out.

Hopefully we can get back to #210814 soon and have a modern builder instead of mixing and matching yarn2nix-moretea and `fetchYarnDeps`. I have a few open PRs for fixing up `fetchYarnDeps` before that, though, and we are currently trying to iron out npm stuff first
