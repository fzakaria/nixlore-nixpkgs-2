From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: fix libopus path on Darwin
Date: Sun, 16 Jul 2023 05:10:47 +0000
Message-ID: <243765.r1531657498@nixpkgs.nixlore.dev>
In-Reply-To: <243765@nixpkgs.nixlore.dev>
References: <243765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243765#pullrequestreview-1531657498
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I verified too that libopus.so is a symlink to libopus.so.0 on Linux.

Reviewed-by: tjni <tjni@users.noreply.github.com>
