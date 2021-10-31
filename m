From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: no sha1 for github tarballs
Date: Sun, 31 Oct 2021 08:41:02 +0000
Message-ID: <143890.c955659709@nixpkgs.nixlore.dev>
In-Reply-To: <143890@nixpkgs.nixlore.dev>
References: <143890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143890#issuecomment-955659709
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we didn't add nix-prefetch-git to the PATH of yarn2nix. Please try again with the latest commit.
