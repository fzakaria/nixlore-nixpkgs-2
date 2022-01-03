From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.18 -> 0.3.19
Date: Mon, 03 Jan 2022 02:50:53 +0000
Message-ID: <153174.c1003841951@nixpkgs.nixlore.dev>
In-Reply-To: <153174@nixpkgs.nixlore.dev>
References: <153174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153174#issuecomment-1003841951
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked back to master for testing...)

Builds `python38Packages.scipy` successfully on macos 10.15 & nixos x86_64.

Builds `python38Packages.numpy` nixos aarch64 (scipy takes too long)
