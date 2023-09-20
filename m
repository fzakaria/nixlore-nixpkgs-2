From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: 1.3.0 -> 3.1.0
Date: Wed, 20 Sep 2023 00:07:42 +0000
Message-ID: <253277.c1726700510@nixpkgs.nixlore.dev>
In-Reply-To: <253277@nixpkgs.nixlore.dev>
References: <253277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253277#issuecomment-1726700510
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a runtime dependency on grep ([fusuma/CHANGELOG.md](https://github.com/iberianpig/fusuma/blob/26f9df0dd529b69e2c0c7a0ccaf28d06a654acef/CHANGELOG.md#v250-2022-09-28)), which has caused a home-manager issue (nix-community/home-manager#4478).
