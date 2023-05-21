From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 2.0.0 -> 2.0.5
Date: Sun, 21 May 2023 12:52:18 +0000
Message-ID: <233184.c1556172635@nixpkgs.nixlore.dev>
In-Reply-To: <233184@nixpkgs.nixlore.dev>
References: <233184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233184#issuecomment-1556172635
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin tests require xcrun (from xcbuild) and xattr (probably from ~samba~ darwin.xattr).
