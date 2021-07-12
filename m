From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systembus-notify: introduce module
Date: Mon, 12 Jul 2021 15:01:44 +0000
Message-ID: <130003.c878352094@nixpkgs.nixlore.dev>
In-Reply-To: <130003@nixpkgs.nixlore.dev>
References: <130003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130003#issuecomment-878352094
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, we should probably put a big, fat warning on this as it's basically a local DoS waiting to happen if any local user can essentially spam all other local users.
