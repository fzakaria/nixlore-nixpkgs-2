From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Mon, 19 Sep 2022 16:06:03 +0000
Message-ID: <162137.c1251227271@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1251227271
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master you'd get it from cache.nixos.org, so try with `--rebuild`
