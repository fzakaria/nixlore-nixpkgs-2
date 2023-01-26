From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: backport patch for free() of ununitialized
Date: Thu, 26 Jan 2023 02:04:56 +0000
Message-ID: <212298.c1404476810@nixpkgs.nixlore.dev>
In-Reply-To: <212298@nixpkgs.nixlore.dev>
References: <212298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212298#issuecomment-1404476810
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it a powerpc64le-linux-specific issue? Not seeing this on Hydra on aarch64-linux and x86_64-linux.
