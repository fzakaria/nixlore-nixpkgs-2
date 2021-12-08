From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] Revert "util-linux: fix static build"
Date: Wed, 08 Dec 2021 15:02:34 +0000
Message-ID: <149530.c988892273@nixpkgs.nixlore.dev>
In-Reply-To: <149530@nixpkgs.nixlore.dev>
References: <149530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149530#issuecomment-988892273
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OfBorg build util-linux.override{systemd=null;}
