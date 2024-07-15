From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper hardeningFlags tests: fix expected behaviour in corner cases, add tests for `stackclashprotection`
Date: Mon, 15 Jul 2024 18:24:09 +0000
Message-ID: <253186.c2229121083@nixpkgs.nixlore.dev>
In-Reply-To: <253186@nixpkgs.nixlore.dev>
References: <253186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253186#issuecomment-2229121083
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have pushed some further fixes and added some tests for the recently added `stackclashprotection` flag.

Would love to get this merged and have a little more green around https://hydra.nixos.org/eval/1807613?filter=hardeningflags&compare=1807605&full=
