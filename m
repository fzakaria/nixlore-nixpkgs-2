From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.05] erofs-utils: 1.6 -> 1.7
Date: Mon, 25 Sep 2023 23:14:29 +0000
Message-ID: <256937.c1734588683@nixpkgs.nixlore.dev>
In-Reply-To: <256937@nixpkgs.nixlore.dev>
References: <256937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256937#issuecomment-1734588683
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on macos 10.15, same error as ofborg. We should probably unmark it as enabled on darwin unless we want to figure out what other requirements that patch had.
