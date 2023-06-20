From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1.cudatoolkit: Fix build failure over missing QT dependencies
Date: Tue, 20 Jun 2023 18:42:25 +0000
Message-ID: <238341.c1599323946@nixpkgs.nixlore.dev>
In-Reply-To: <238341@nixpkgs.nixlore.dev>
References: <238341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238341#issuecomment-1599323946
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238341 --extra-nixpkgs-config '{ config.cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
