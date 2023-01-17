From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] libcamera: 0.0.1 -> 0.0.3
Date: Tue, 17 Jan 2023 21:55:53 +0000
Message-ID: <207987.c1386122927@nixpkgs.nixlore.dev>
In-Reply-To: <207987@nixpkgs.nixlore.dev>
References: <207987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207987#issuecomment-1386122927
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport broke the pipewire build.

https://hydra.nixos.org/build/205716318

cc @fabianhauser @Mindavi
