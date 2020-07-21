From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageExifTool: 11.85 -> 12.00
Date: Tue, 21 Jul 2020 17:24:04 +0000
Message-ID: <93555.rc458264862@nixpkgs.nixlore.dev>
In-Reply-To: <93555.rc457698156@nixpkgs.nixlore.dev>
References: <93555@nixpkgs.nixlore.dev> <93555.rc457698156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93555#discussion_r458264862
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9867,11 +9867,11 @@ let
>    # TODO: use CPAN version

The checksum matches what's on `mirror://cpan/authors/id/E/EX/EXIFTOOL/Image-ExifTool-12.00.tar.gz` so don't see a reason why it shouldn't use cpan.
