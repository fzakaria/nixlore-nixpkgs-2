From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGoModule/buildGoPackage: Remove go references from lib,libexec
Date: Fri, 28 Aug 2020 12:15:02 +0000
Message-ID: <96538.c682492332@nixpkgs.nixlore.dev>
In-Reply-To: <96538@nixpkgs.nixlore.dev>
References: <96538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96538#issuecomment-682492332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `buildGoModule`? Nothing uses libexec.

Eventually docker and co could be migrated to it at which point it will be used.
