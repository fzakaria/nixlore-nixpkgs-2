From: "dmarcoux" <dmarcoux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing desktop file for ranger
Date: Mon, 08 Jun 2020 19:03:19 +0000
Message-ID: <89432.c640813804@nixpkgs.nixlore.dev>
In-Reply-To: <89432@nixpkgs.nixlore.dev>
References: <89432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89432#issuecomment-640813804
X-GitHub-Login: dmarcoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed ranger with `home.packages` (like this `home.packages = [ (pkgs.ranger.override { highlight = null; }) ];`)
