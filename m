From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit_openresty: init at 2.1-20220915
Date: Fri, 30 Dec 2022 02:11:42 +0000
Message-ID: <206812.c1367685886@nixpkgs.nixlore.dev>
In-Reply-To: <206812@nixpkgs.nixlore.dev>
References: <206812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206812#issuecomment-1367685886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to answer the why question:
This is required to fix a warning when using the openresty nginx lua module and I am building on support for that and some addon in nixpkgs.
