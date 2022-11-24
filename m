From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etcd: add package option
Date: Thu, 24 Nov 2022 08:26:17 +0000
Message-ID: <202611.c1326108366@nixpkgs.nixlore.dev>
In-Reply-To: <202611@nixpkgs.nixlore.dev>
References: <202611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202611#issuecomment-1326108366
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The benefit is being able to override the package.

If you need to do this why not override  `pkgs.etcd`?
