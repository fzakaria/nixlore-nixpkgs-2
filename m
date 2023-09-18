From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imagemagick: 7.1.1-15 -> 7.1.1-18
Date: Mon, 18 Sep 2023 13:21:58 +0000
Message-ID: <255817.c1723399635@nixpkgs.nixlore.dev>
In-Reply-To: <255817@nixpkgs.nixlore.dev>
References: <255817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255817#issuecomment-1723399635
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this breaks the `perlPackages.ImageMagick`. We probably need to wait for a [new release](https://www.cpan.org/authors/id/J/JC/JCRISTY/) before merging?
