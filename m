From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: switch default from gcc10 to gcc11
Date: Tue, 24 May 2022 15:33:06 +0000
Message-ID: <174282.c1136081169@nixpkgs.nixlore.dev>
In-Reply-To: <174282@nixpkgs.nixlore.dev>
References: <174282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174282#issuecomment-1136081169
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand this line. Oh you meant you rebuilt those because you based on staging? (as this commit doesn't switch that)

This commit is on top of master (not staging) unsure why I had a stdenv rebuild and a couple hundred rebuilds though.
