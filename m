From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_9: pull patch to add missing git-dir flags
Date: Sun, 12 Jun 2022 10:32:54 +0000
Message-ID: <177353.c1153124495@nixpkgs.nixlore.dev>
In-Reply-To: <177353@nixpkgs.nixlore.dev>
References: <177353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177353#issuecomment-1153124495
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a bit complicated, see [NixOS/nix#6643 (comment)](https://github.com/NixOS/nix/pull/6643#issue-1267393749): the problem was fixed in Nix 2.8, then a conflicting merge destroyed part of the fix so the problem reappeared in Nix 2.9, and that patch restores the original fix.

Ah ok, makes sense them.
