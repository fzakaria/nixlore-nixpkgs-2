From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: 1.38.0 -> 2.4.0
Date: Sun, 30 Oct 2022 18:49:05 +0000
Message-ID: <198469.c1296325773@nixpkgs.nixlore.dev>
In-Reply-To: <198469@nixpkgs.nixlore.dev>
References: <198469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198469#issuecomment-1296325773
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to tell whether things are failing on `master` without having to verify each package individually?

You can script it with [`hydra-check`](https://github.com/nix-community/hydra-check).
