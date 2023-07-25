From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Tue, 25 Jul 2023 20:13:27 +0000
Message-ID: <245431.c1650488741@nixpkgs.nixlore.dev>
In-Reply-To: <245431@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#issuecomment-1650488741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this breaks on Darwin https://gitlab.com/inkscape/lib2geom/-/issues/62 and aarch64-linux https://gitlab.com/inkscape/lib2geom/-/issues/63
