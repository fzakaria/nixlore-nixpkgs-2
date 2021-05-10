From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Mon, 10 May 2021 23:29:00 +0000
Message-ID: <121786.c837493211@nixpkgs.nixlore.dev>
In-Reply-To: <121786@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#issuecomment-837493211
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp You can add "nixpkgs-update: no auto update" to a comment in the expression, or ask me to add it to the [Skiplist](https://github.com/ryantm/nixpkgs-update/blob/master/src/Skiplist.hs) if you don't want nixpkgs-update to touch it.
