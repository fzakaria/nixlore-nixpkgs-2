From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Tue, 25 Apr 2023 12:51:11 +0000
Message-ID: <227873.c1521737105@nixpkgs.nixlore.dev>
In-Reply-To: <227873@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#issuecomment-1521737105
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should target `staging`, though, right? (https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-staging-branch)

Not really, the number of rebuilds is below 500 (thanks to #222471), we are in the clear for master.
