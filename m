From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zld 1.3.3
Date: Sat, 19 Mar 2022 03:18:42 +0000
Message-ID: <164663.c1072928185@nixpkgs.nixlore.dev>
In-Reply-To: <164663@nixpkgs.nixlore.dev>
References: <164663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164663#issuecomment-1072928185
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly tested this on arm and got some errors. absolutely no worries though.
also, there was an interesting article on linkers, rust and nixos recently.
https://matklad.github.io/2022/03/14/rpath-or-why-lld-doesnt-work-on-nixos.html
you might need to do stuff with the rpath as well, just putting it for your information.
