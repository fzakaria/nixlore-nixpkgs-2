From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: only use cryptsetup units if systemd was built with it
Date: Sun, 30 Jan 2022 11:01:26 +0000
Message-ID: <157053.c1025118368@nixpkgs.nixlore.dev>
In-Reply-To: <157053@nixpkgs.nixlore.dev>
References: <157053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157053#issuecomment-1025118368
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implemented your suggested approach, because sometimes pragmatism is better than thinking "but then we should do it _properly properly_" (thank you @ma27)
