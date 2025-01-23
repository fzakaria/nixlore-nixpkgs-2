From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Thu, 23 Jan 2025 21:17:58 +0000
Message-ID: <255890.c2611036983@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-2611036983
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bun 1.2 now uses a text lock file, we may be able to parse this and handle dependencies similar to how we do for package-lock.json in the npm builder.

HI thanks for the reply I am going to try to implement as much of this issue https://github.com/NixOS/nixpkgs/issues/335534 which I think the hooks way is much better than a builder, today.
