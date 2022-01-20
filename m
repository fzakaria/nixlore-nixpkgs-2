From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build container with init script
Date: Thu, 20 Jan 2022 10:24:35 +0000
Message-ID: <155839.c1017326782@nixpkgs.nixlore.dev>
In-Reply-To: <155839@nixpkgs.nixlore.dev>
References: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839#issuecomment-1017326782
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting points to https://github.com/NixOS/nixpkgs/commit/4014fb6a64bc5f68326fc08cbaa83475db1fae8e cc @roberth
