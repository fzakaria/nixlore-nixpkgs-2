From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Sat, 10 Jul 2021 18:21:42 +0000
Message-ID: <125730.c877681624@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-877681624
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, no, there's interest.

The PR was lost to time. It would have been okay for you to ask earlier.

We'll need a quick rebase to include only the U-Boot patch; the arm-trusted-firmware hash was changed by another PR. This change is still (probably) required for 2021.07, given the patch hasn't been merged by upstream yet.
