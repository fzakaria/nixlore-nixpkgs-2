From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.jax` build failure on x86_64-linux as of `7554374d`
Date: Tue, 02 Aug 2022 03:00:30 +0000
Message-ID: <183173.c1201959705@nixpkgs.nixlore.dev>
In-Reply-To: <183173@nixpkgs.nixlore.dev>
References: <183173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183173#issuecomment-1201959705
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest release appears to be https://github.com/google/jax/releases/tag/jax-v0.3.15. I'll try upgrading jax/jaxlib to that to see if that fixes this. o/w we should file an upstream bug report
