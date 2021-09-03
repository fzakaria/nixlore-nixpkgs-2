From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Fri, 03 Sep 2021 15:56:38 +0000
Message-ID: <127249.c912643808@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-912643808
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice, and as of June 24 we can do `mkShellNoCC` in shell.nix.
