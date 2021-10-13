From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tornado_5: 5.1.1 -> 6.1
Date: Wed, 13 Oct 2021 23:34:03 +0000
Message-ID: <141272.c942798124@nixpkgs.nixlore.dev>
In-Reply-To: <141272@nixpkgs.nixlore.dev>
References: <141272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141272#issuecomment-942798124
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would work, r-burns. r-ryantm normally will try to check if the version is compatible with the attrpath version pin, but if there is an updateScript it trusts the updateScript to know best.
