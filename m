From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-*: static link by default
Date: Thu, 25 May 2023 08:13:58 +0000
Message-ID: <233718.c1562477684@nixpkgs.nixlore.dev>
In-Reply-To: <233718@nixpkgs.nixlore.dev>
References: <233718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233718#issuecomment-1562477684
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

once we're at tinycc-musl we can start using bash if that'd help.
it's only a handful of cases we need to remember `-B` right now
