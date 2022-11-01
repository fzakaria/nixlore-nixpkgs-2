From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.babel: 2.10.3 -> 2.11.0
Date: Tue, 01 Nov 2022 18:05:22 +0000
Message-ID: <198989.c1298911585@nixpkgs.nixlore.dev>
In-Reply-To: <198989@nixpkgs.nixlore.dev>
References: <198989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198989#issuecomment-1298911585
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this. I noticed that tests on darwin were disabled in https://github.com/NixOS/nixpkgs/commit/e3065afa4434bf19fd61e89f05145b5a868310b6 three years ago, but they pass locally for me on my aarch64-darwin machine. If you have bandwidth, could you try enabling them again? If not, I can work on it after this is merged.
