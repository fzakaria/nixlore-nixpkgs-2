From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] backport: nixos/btrfs autoScrub: don't fail when scrub finishes successfully
Date: Sat, 04 Jul 2020 11:39:49 +0000
Message-ID: <91162.c653755219@nixpkgs.nixlore.dev>
In-Reply-To: <91162@nixpkgs.nixlore.dev>
References: <91162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91162#issuecomment-653755219
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A one-time test might not catch unintended longterm consequences or breakage in edge-cases. In that case I'd rather let this sit in unstable for a bit. If nothing has happened until then, please ping me again in a week. Or if you're actively testing it yourself, 3 days are probably enough too.
