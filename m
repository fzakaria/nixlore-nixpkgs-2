From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Sat, 12 Aug 2023 17:02:32 +0000
Message-ID: <239450.c1676006991@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1676006991
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheBrainScrambler you should be able to PR to my branch https://github.com/hughobrien/nixpkgs/tree/fallout-ce - then it'll get merged together. I took at look at your files and I like it, thank you.

A simple wrapper that prevents @SuperSandro2000 's experience with some basic guidance seems pretty reasonable to me. I confess, for my particular assets (from Steam) that I had to `strace` to see what the binary was looking for and there's no need to propagate that pain.
