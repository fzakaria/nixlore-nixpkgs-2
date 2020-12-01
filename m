From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirage: 0.5.2 -> 0.6.4
Date: Tue, 01 Dec 2020 13:56:39 +0000
Message-ID: <99121.c736567370@nixpkgs.nixlore.dev>
In-Reply-To: <99121@nixpkgs.nixlore.dev>
References: <99121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99121#issuecomment-736567370
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirage has never built on darwin so let's remove darwin from meta.platforms.

https://hydra.nixos.org/job/nixpkgs/trunk/mirage-im.x86_64-darwin/all
