From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc465cn[lpr,cupswrapper]: init at 1.0.1-1
Date: Tue, 29 Nov 2022 23:13:13 +0000
Message-ID: <200773.c1331438839@nixpkgs.nixlore.dev>
In-Reply-To: <200773@nixpkgs.nixlore.dev>
References: <200773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200773#issuecomment-1331438839
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits adding the files to `pkgs/top-level/all-packages.nix` will have to be squashed into the commits for adding the files. In the end, there should be one commit for each package, with each commit adding the new file for the package and adding the line in `all-packages.nix`.
