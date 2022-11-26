From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sat, 26 Nov 2022 13:28:37 +0000
Message-ID: <201997.c1328046714@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328046714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but note because I thought it was broken, I did _not_ update that hash in this PR. So it's likely there's a mismatch, and you're building against the `deps` of a prior version.
