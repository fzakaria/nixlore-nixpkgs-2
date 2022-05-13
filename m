From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh completions of systemPackages are not in fpath?
Date: Fri, 13 May 2022 19:44:02 +0000
Message-ID: <172915.c1126398465@nixpkgs.nixlore.dev>
In-Reply-To: <172915@nixpkgs.nixlore.dev>
References: <172915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172915#issuecomment-1126398465
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. This is handled by the `programs.zsh` NixOS module, which I neglected to enable.
