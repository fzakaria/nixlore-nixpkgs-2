From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update MLT
Date: Tue, 09 Nov 2021 14:49:07 +0000
Message-ID: <126746.c964221333@nixpkgs.nixlore.dev>
In-Reply-To: <126746@nixpkgs.nixlore.dev>
References: <126746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126746#issuecomment-964221333
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird state is now that we have `nixpkgs/pkgs/development/libraries/mlt/default.nix` on version 6.26 (not very up to date), and a (cleaner?) `nixpkgs/pkgs/development/libraries/mlt/qt-5.nix` which was more recently updated to 7.0 by @ttuegel . Latest released version is 7.2.

Where do we go from there? Can we drop the 6.* versions?
