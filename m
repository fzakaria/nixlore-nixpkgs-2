From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS kernel panic in 21.05
Date: Sat, 28 Aug 2021 20:36:18 +0000
Message-ID: <134914.c907686439@nixpkgs.nixlore.dev>
In-Reply-To: <134914@nixpkgs.nixlore.dev>
References: <134914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134914#issuecomment-907686439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI `zfsUnstable` on 21.05 points to a *stable* ZFS 2.1, so if you can upgrade to a newer ZFS, but want to remain on a stable NixOS, that might be a workaround for you.
