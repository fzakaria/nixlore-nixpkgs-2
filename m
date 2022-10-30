From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Sun, 30 Oct 2022 22:04:04 +0000
Message-ID: <193706.c1296360549@nixpkgs.nixlore.dev>
In-Reply-To: <193706@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#issuecomment-1296360549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't work because the let in only uses local variables.
