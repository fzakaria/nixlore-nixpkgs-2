From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-linux" support
Date: Sun, 31 Jul 2022 12:22:17 +0000
Message-ID: <183260.c1200414284@nixpkgs.nixlore.dev>
In-Reply-To: <183260@nixpkgs.nixlore.dev>
References: <183260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183260#issuecomment-1200414284
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WhyNotHugo looks good but I don't have an arm64 nix box to verify. I'm also not sure of the "correctness" of the way the different archs are gated (just visually comparing with other derivations in nixpkgs, not that there's not 50 different approaches 😅) - I'd suggest posting in the "PRs ready for review" thread.
