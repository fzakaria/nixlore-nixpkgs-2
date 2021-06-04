From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 0.3.1 -> 0.5.0
Date: Fri, 04 Jun 2021 08:49:33 +0000
Message-ID: <125622.c854492586@nixpkgs.nixlore.dev>
In-Reply-To: <125622@nixpkgs.nixlore.dev>
References: <125622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125622#issuecomment-854492586
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think anyone using cosign right now is or should be aware it's pre-release software and they're on the cutting edge. That's why the GH releases are marked pre-release and it's a 0.X.X semver which allows breaking changes.
If anyone is using it on stable then it'd be best if actually breaking changes are backported, but I'd also prefer if users followed unstable or master specifically for this package
