From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_24: build from source
Date: Mon, 09 Oct 2023 07:07:47 +0000
Message-ID: <258871.c1752449905@nixpkgs.nixlore.dev>
In-Reply-To: <258871@nixpkgs.nixlore.dev>
References: <258871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258871#issuecomment-1752449905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg says that eval fails, by the way.

When 24 goes out of support, I expect it to soon be marked with `knownVulnerabilities`.  From that point it won't be getting new binaries on cache.nixos.org.  For those that still want to use it, binary electron will be easier in that phase.
