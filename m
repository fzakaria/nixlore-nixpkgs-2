From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.4.0
Date: Tue, 04 Oct 2022 10:42:28 +0000
Message-ID: <190223.c1266753486@nixpkgs.nixlore.dev>
In-Reply-To: <190223@nixpkgs.nixlore.dev>
References: <190223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190223#issuecomment-1266753486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s due to [this change](https://gitlab.gnome.org/jwestman/blueprint-compiler/-/commit/68610a7dbabb30a788d99a1e9a1556aa578d1dcd) – blueprint now depends on `pygobject3`.
