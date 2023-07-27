From: "exploitoverload" <exploitoverload@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psudohash: init at unstable-2023-05-15
Date: Thu, 27 Jul 2023 18:24:26 +0000
Message-ID: <245421.c1654181908@nixpkgs.nixlore.dev>
In-Reply-To: <245421@nixpkgs.nixlore.dev>
References: <245421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245421#issuecomment-1654181908
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like a simple python script with no external dependencies, we can just use `stdenv.mkDerivation` and `patchShebangs`and call it a day.

@NickCao Done! Updated with patchShebangs and stdenv :wink:
