From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Fri, 26 Mar 2021 13:28:28 +0000
Message-ID: <115310.c808220158@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-808220158
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I get this reproducibly - Do you have any idea why? I now had to revert the bootloader from a live system twice and I'm sure it's this commit.
