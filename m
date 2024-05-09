From: "samrose" <samrose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: node-gyp fails to build due to hardcoded Xcode SDK paths in patch
Date: Thu, 09 May 2024 20:23:47 +0000
Message-ID: <239371.c2103361823@nixpkgs.nixlore.dev>
In-Reply-To: <239371@nixpkgs.nixlore.dev>
References: <239371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239371#issuecomment-2103361823
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah we should probably make this patch dependent on whether or not we're in a Nix build I suppose

How would you go about doing that?
