From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Tue, 12 Jan 2021 19:33:01 +0000
Message-ID: <109120.c758886315@nixpkgs.nixlore.dev>
In-Reply-To: <109120@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#issuecomment-758886315
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a new PR (which is ready), I have normalized "pkgs/misc/vscode-extensions/default.nix". Refactored to respect alphabetical order, standardized meta-data, filled meta-data for currently available extensions. Removed `stdenv.lib`. I need this PR to be approved before I can push the new PR so I do not mix new extensions and global refactoring. Would appreciate if anyone can merge this. Thanks.
