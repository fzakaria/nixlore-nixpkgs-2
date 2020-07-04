From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] backport: nixos/btrfs autoScrub: don't fail when scrub finishes successfully
Date: Sat, 04 Jul 2020 11:03:47 +0000
Message-ID: <91162.c653751984@nixpkgs.nixlore.dev>
In-Reply-To: <91162@nixpkgs.nixlore.dev>
References: <91162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91162#issuecomment-653751984
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you only tried this once or have you been using it for a while? The testing standard for stable-branches is a bit higher than unstable, we should be reasonably sure that this will not break anybodies setup. Given that, do you think its good to go?
