From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Thu, 18 Aug 2022 15:22:34 +0000
Message-ID: <182360.c1219627288@nixpkgs.nixlore.dev>
In-Reply-To: <182360@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#issuecomment-1219627288
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [SuperSandro2000](https://github.com/SuperSandro2000) added the [2.status: merge conflict](https://github.com/NixOS/nixpkgs/labels/2.status%3A%20merge%20conflict) label [3 days ago](https://github.com/NixOS/nixpkgs/pull/182360#event-7189852229)

Rebased onto current `nixos-unstable` ( 762b003329510ea855b4097a37511eb19c7077f0 ) and resolved the conflict (just had to rerun `md-to-db.sh`).  cups-pdf vm test still passes.
