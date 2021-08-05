From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] aspell: fix buffer overflow in objstack
Date: Thu, 05 Aug 2021 18:25:51 +0000
Message-ID: <131926.c893684811@nixpkgs.nixlore.dev>
In-Reply-To: <131926@nixpkgs.nixlore.dev>
References: <131926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131926#issuecomment-893684811
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A sneaky cherry-pick back to `release-21.05` builds `aspell` successfully, macos 10.15 & nixos x86_64
