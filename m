From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined.scheme-full: texlive-aalok-0.2': No such file or directory
Date: Thu, 06 May 2021 13:47:31 +0000
Message-ID: <121885.c833537100@nixpkgs.nixlore.dev>
In-Reply-To: <121885@nixpkgs.nixlore.dev>
References: <121885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121885#issuecomment-833537100
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@feijoas Try doing `nix-store --repair-path /nix/store/xd1jx5x3835wz17y8rh6qx2vm92x73i1-texlive-aalok-0.2`
