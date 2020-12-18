From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: 1.3.9 -> 1.4.0
Date: Fri, 18 Dec 2020 10:07:44 +0000
Message-ID: <105957.c748000082@nixpkgs.nixlore.dev>
In-Reply-To: <105957@nixpkgs.nixlore.dev>
References: <105957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105957#issuecomment-748000082
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

https://github.com/r-ryantm/nixpkgs/blob/a76886f82cd953536e073a5d5fa1bdf291beb9b8/pkgs/tools/bluetooth/blueberry/default.nix#L84-L87

Already handles patchShebangs . I also built it locally and made sure that all executables there have /nix/store shebangs.
