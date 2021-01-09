From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Many updates
Date: Sat, 09 Jan 2021 01:07:48 +0000
Message-ID: <108801.c757068822@nixpkgs.nixlore.dev>
In-Reply-To: <108801@nixpkgs.nixlore.dev>
References: <108801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108801#issuecomment-757068822
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what other maintainers would prefer, but I would prefer this to be split in multiple commits. At least, one for the bump and other for the refactors (migrating to cmake, moving to libraries).

Moving files to more meaningful locations doesn't change the outputs. After all, if someone was crazy enough, all the packages could be put in a same directory...
