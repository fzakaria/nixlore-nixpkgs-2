From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.heystone: fix darwin dylibs
Date: Sun, 05 Feb 2023 05:25:37 +0000
Message-ID: <214680.c1416926603@nixpkgs.nixlore.dev>
In-Reply-To: <214680@nixpkgs.nixlore.dev>
References: <214680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214680#issuecomment-1416926603
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bytepatch seemed to still fail:

https://github.com/NixOS/nixpkgs/pull/214680/checks?check_run_id=11115691727
