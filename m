From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /home to pathsNeededForBoot
Date: Sun, 04 Dec 2022 07:36:56 +0000
Message-ID: <203768.c1336341270@nixpkgs.nixlore.dev>
In-Reply-To: <203768@nixpkgs.nixlore.dev>
References: <203768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203768#issuecomment-1336341270
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin don't the contents of the paths in `pathsNeededForBoot` get included in the initrd filesystem image?
