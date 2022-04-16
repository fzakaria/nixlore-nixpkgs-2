From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: 2022-02-04 -> 0.8.0
Date: Sat, 16 Apr 2022 06:48:40 +0000
Message-ID: <168770.c1100588505@nixpkgs.nixlore.dev>
In-Reply-To: <168770@nixpkgs.nixlore.dev>
References: <168770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168770#issuecomment-1100588505
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not easy to add Darwin support:
https://github.com/NixOS/nixpkgs/pull/146052
https://github.com/NixOS/nixpkgs/pull/145526

Since every failed, I will remove Darwin from supported platform.
