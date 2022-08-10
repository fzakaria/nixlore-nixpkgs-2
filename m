From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-systemd-exporter: 0.4.0 -> 0.5.0
Date: Wed, 10 Aug 2022 22:32:45 +0000
Message-ID: <184452.c1211350597@nixpkgs.nixlore.dev>
In-Reply-To: <184452@nixpkgs.nixlore.dev>
References: <184452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184452#issuecomment-1211350597
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prometheus-systemd-exporter [0.4.0 → 0.5.0](https://github.com/prometheus-community/systemd_exporter/compare/v0.4.0...v0.5.0) changed the name of some flags and fields.  The NixOS test must be updated to follow those changes.  :(

The necessary changes: https://github.com/r-ryantm/nixpkgs/pull/7
