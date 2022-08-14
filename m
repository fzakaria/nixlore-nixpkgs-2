From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: allow disabling cone mode for sparse checkouts
Date: Sun, 14 Aug 2022 17:04:38 +0000
Message-ID: <185150.c1214415737@nixpkgs.nixlore.dev>
In-Reply-To: <185150@nixpkgs.nixlore.dev>
References: <185150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185150#issuecomment-1214415737
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is, though I'm unsure as to if I should split [this change](https://github.com/NixOS/nixpkgs/pull/185150/files#diff-c163f2ed002f48c178ff2133f0b844ce14dfab51fda659beeda0b3fc17522e42) (switching away from the implicit derivation to string coercion in `itch`) into a separate commit.
