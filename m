From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password op commandline no longer works since desktop app integration was introduced
Date: Tue, 03 Oct 2023 14:21:29 +0000
Message-ID: <258139.c1745082860@nixpkgs.nixlore.dev>
In-Reply-To: <258139@nixpkgs.nixlore.dev>
References: <258139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258139#issuecomment-1745082860
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also reproduce on my system after upgrading to v8.10.16 (#256365). Could 1Password be attempting to communicate via some channel that's just broken on Nix?
