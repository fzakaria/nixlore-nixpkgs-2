From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 252.1 -> 252.3
Date: Wed, 14 Dec 2022 00:29:15 +0000
Message-ID: <205946.c1350169486@nixpkgs.nixlore.dev>
In-Reply-To: <205946@nixpkgs.nixlore.dev>
References: <205946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205946#issuecomment-1350169486
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.systemd-boot` seems to have been broken before, but I succesfully ran `nixosTests.systemd`  and `nixosTests.networking.networkd.*`.
