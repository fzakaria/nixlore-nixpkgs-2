From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: bwrap: can't chdir to $PWD: no such file or directory
Date: Thu, 07 May 2026 05:11:49 +0000
Message-ID: <241151.c4394303312@nixpkgs.nixlore.dev>
In-Reply-To: <241151@nixpkgs.nixlore.dev>
References: <241151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241151#issuecomment-4394303312
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the root cause: https://github.com/NixOS/nixpkgs/pull/517535
