From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 17:17:06 +0000
Message-ID: <239636.rc1248903109@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.f397309f4e6c@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.f397309f4e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248903109
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-aux/pandoc-filters/link-manpages.nix b/doc/build-aux/pandoc-filters/link-manpages.nix

Some of these are still used by nixos-search. Can we remove them now @ncfavier, or should we wait?
