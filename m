From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lomiri: init basic development stuff
Date: Sun, 02 Jul 2023 20:08:49 +0000
Message-ID: <236282.c1616804550@nixpkgs.nixlore.dev>
In-Reply-To: <236282@nixpkgs.nixlore.dev>
References: <236282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236282#issuecomment-1616804550
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've tried locally adding something to the package set that doesn't need Qt & building it with `--argstr crossSystem aarch64-linux` and that works fine, so I think the package set is done correct for cross. Bump.
