From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Fri, 03 Mar 2023 11:55:08 +0000
Message-ID: <219330.c1453421188@nixpkgs.nixlore.dev>
In-Reply-To: <219330@nixpkgs.nixlore.dev>
References: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330#issuecomment-1453421188
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebooting into the new installation does not work.

The boot loader complains about missing `loader.conf` and fails to boot.
