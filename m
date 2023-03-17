From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimpPlugins.resynthesizer: requires python2
Date: Fri, 17 Mar 2023 14:05:58 +0000
Message-ID: <221599.c1473897518@nixpkgs.nixlore.dev>
In-Reply-To: <221599@nixpkgs.nixlore.dev>
References: <221599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221599#issuecomment-1473897518
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened https://github.com/NixOS/nixpkgs/pull/221660 that will at least make it fail loudly when resynthesizer is used with incompatible GIMP.
