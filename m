From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump Roon-Server to latest version and fix bug
Date: Thu, 23 Jul 2020 00:59:27 +0000
Message-ID: <92945.c662770397@nixpkgs.nixlore.dev>
In-Reply-To: <92945@nixpkgs.nixlore.dev>
References: <92945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92945#issuecomment-662770397
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: `RAATServer` seems to not be able to find ALSA on NixOS. I suspect we may need to `patchelf` it.
