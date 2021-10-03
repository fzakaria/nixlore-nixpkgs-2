From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: disable flaky test
Date: Sun, 03 Oct 2021 17:07:51 +0000
Message-ID: <138236.c932989855@nixpkgs.nixlore.dev>
In-Reply-To: <138236@nixpkgs.nixlore.dev>
References: <138236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138236#issuecomment-932989855
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on 21.05 is [failing](https://hydra.nixos.org/job/nixos/release-21.05/nixpkgs.vector.x86_64-linux/all) as well. Might want to backport this?
