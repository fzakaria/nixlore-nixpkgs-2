From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: expose zfs package as readonly attribute
Date: Thu, 18 Feb 2021 17:14:17 +0000
Message-ID: <111591.c781499770@nixpkgs.nixlore.dev>
In-Reply-To: <111591@nixpkgs.nixlore.dev>
References: <111591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111591#issuecomment-781499770
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your last commit (9c6a9d0458e32ca8e2ee373cb5644d951571b8bd) changes the code so that `virtualisation.lxd.zfsSupport` no longer has any effect. This should either be documented or changed.
