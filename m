From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: remove `rec` to support `overrideScope'`
Date: Sat, 12 Jul 2025 03:43:28 +0000
Message-ID: <244083.c3064614614@nixpkgs.nixlore.dev>
In-Reply-To: <244083@nixpkgs.nixlore.dev>
References: <244083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244083#issuecomment-3064614614
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther gnustep has since been migrated to pkgs/by-name (4d96ec04543aa0885a5e12b86eb3ccfd93292c68) where they're all freestanding instead of in a scope: this PR no longer makes sense, and the problem it was meant to address is no longer a problem!

thank you so much for the offer to review though
