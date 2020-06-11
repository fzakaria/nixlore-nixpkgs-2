From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.6.13 -> 3.6.14
Date: Thu, 11 Jun 2020 18:17:57 +0000
Message-ID: <89884.c642851232@nixpkgs.nixlore.dev>
In-Reply-To: <89884@nixpkgs.nixlore.dev>
References: <89884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89884#issuecomment-642851232
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the recent hydra evaluations of release-20.03 [have all failed](https://hydra.nixos.org/job/nixos/release-20.03/tested#tabs-constituents) – at first look because of a problem with the aarch64 builders – this important security patch hasn't reached the stable channel yet.
Whom to ping for getting the build infra fixed?
