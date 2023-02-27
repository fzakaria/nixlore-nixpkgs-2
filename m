From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix `separate-debug-info` with lld
Date: Mon, 27 Feb 2023 07:30:18 +0000
Message-ID: <218301.r1315026061@nixpkgs.nixlore.dev>
In-Reply-To: <218301@nixpkgs.nixlore.dev>
References: <218301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218301#pullrequestreview-1315026061
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

sl built with pkgsLLVM.stdenv and separate debug info and firefox both have working debuginfo in gdb.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
