From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Sun, 10 Sep 2023 10:11:16 +0000
Message-ID: <250435.c1712773252@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1712773252
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why `or-tools` is not present in your nixpkgs-review report at all.

I think nixpkgs-review only reports on packages that are affected by the change. `or-tools` is not, it just needs to be built for `openroad`.
