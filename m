From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Fri, 08 Jul 2022 09:18:35 +0000
Message-ID: <115328.c1178755195@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#issuecomment-1178755195
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the sound of that. I suggest also adding a "none" option. There might very well be instances where you do not want a web server running on the same host to front it.
