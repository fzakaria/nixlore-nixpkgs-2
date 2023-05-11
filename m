From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] nixos/automysqlbackup: add some missing permissions
Date: Thu, 11 May 2023 12:49:48 +0000
Message-ID: <231279.c1543940363@nixpkgs.nixlore.dev>
In-Reply-To: <231279@nixpkgs.nixlore.dev>
References: <231279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231279#issuecomment-1543940363
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. backporting the rename is maybe questionable.

the permissions fix seems useful though. the test also fails on this branch.
