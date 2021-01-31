From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: init at 2.2.3
Date: Sun, 31 Jan 2021 23:48:51 +0000
Message-ID: <111366.c770474324@nixpkgs.nixlore.dev>
In-Reply-To: <111366@nixpkgs.nixlore.dev>
References: <111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111366#issuecomment-770474324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused. Ofborg sees stdenv.lib? Is it the stdenv.cc.cc.lib that's bothering Ofborg? But why was this no issue with the previous commit?

It is probably because a stdenv.lib got merged into master.

@ofborg eval
