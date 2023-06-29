From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yarl: 1.8.2 -> 1.9.2
Date: Thu, 29 Jun 2023 18:02:26 +0000
Message-ID: <234880.c1613588509@nixpkgs.nixlore.dev>
In-Reply-To: <234880@nixpkgs.nixlore.dev>
References: <234880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234880#issuecomment-1613588509
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason I've been reluctant to move forward with this PR is because I'm concerned this would impact more people trying to build/tweak the packages on x86 machines... we should probably try and isolate that problem and see if we can track it separately.

Filed #240574. This doesn't need to hold back this PR, since it's already a problem on the main branch.
