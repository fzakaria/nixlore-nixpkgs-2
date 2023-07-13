From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Thu, 13 Jul 2023 00:48:04 +0000
Message-ID: <240974.c1633379523@nixpkgs.nixlore.dev>
In-Reply-To: <240974@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#issuecomment-1633379523
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, if it fails to compile on Darwin I'll probably remove it from `meta.platforms` as I have no way of maintaining the package for darwin myself, unless anyone else wants to help maintain for darwin.
