From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inconsolata: revert to working unstable version
Date: Mon, 06 Sep 2021 16:50:50 +0000
Message-ID: <136647.c913768844@nixpkgs.nixlore.dev>
In-Reply-To: <136647@nixpkgs.nixlore.dev>
References: <136647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136647#issuecomment-913768844
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to source from https://github.com/googlefonts/Inconsolata

Also you might want to swap to `stdenvNoCC` as it'll need less rebuilds
