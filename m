From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtpm: 0.7.0 -> 0.7.1
Date: Sun, 20 Feb 2022 01:45:24 +0000
Message-ID: <160746.c1046140413@nixpkgs.nixlore.dev>
In-Reply-To: <160746@nixpkgs.nixlore.dev>
References: <160746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160746#issuecomment-1046140413
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're at it, could you add `nixosTests.systemd-cryptenroll` to the `passthru.tests`? They pass for me BTW on nixos x86_64.
