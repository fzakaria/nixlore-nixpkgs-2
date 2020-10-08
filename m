From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.8.4 -> 0.8.5
Date: Thu, 08 Oct 2020 15:47:29 +0000
Message-ID: <99965.c705658883@nixpkgs.nixlore.dev>
In-Reply-To: <99965@nixpkgs.nixlore.dev>
References: <99965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99965#issuecomment-705658883
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test zfs.stable zfs.unstable

Testing unstable as well, because the change in `postInstall` theoretically affects it as well.
