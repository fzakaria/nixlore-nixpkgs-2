From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pandas: remove optional dependencies
Date: Tue, 23 Nov 2021 21:23:32 +0000
Message-ID: <147187.c977180836@nixpkgs.nixlore.dev>
In-Reply-To: <147187@nixpkgs.nixlore.dev>
References: <147187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147187#issuecomment-977180836
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might break some reverse dependencies if they did not specify their dependencies correctly.
