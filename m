From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Sat, 29 Apr 2023 22:35:02 +0000
Message-ID: <228969.c1528887507@nixpkgs.nixlore.dev>
In-Reply-To: <228969@nixpkgs.nixlore.dev>
References: <228969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228969#issuecomment-1528887507
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.2.19 actually built on darwin (https://hydra.nixos.org/job/nixpkgs/trunk/vagrant.aarch64-darwin), so the upgrade definitely leads to a regression there.
