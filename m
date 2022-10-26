From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Wed, 26 Oct 2022 09:58:41 +0000
Message-ID: <197876.c1291791304@nixpkgs.nixlore.dev>
In-Reply-To: <197876@nixpkgs.nixlore.dev>
References: <197876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197876#issuecomment-1291791304
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed the configuration for the xray module to `settings`, updated the package version to 1.6.1 and rebased

I'll look into the root thing, but I'm not clear myself since the install script from the repo of the package usually runs it as root (not that it's 100% necessary, I just haven't messed with it)
