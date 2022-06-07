From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use `makeInitrdNG` to shrink ramdisk size
Date: Tue, 07 Jun 2022 20:36:37 +0000
Message-ID: <176796.c1149142094@nixpkgs.nixlore.dev>
In-Reply-To: <176796@nixpkgs.nixlore.dev>
References: <176796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176796#issuecomment-1149142094
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test boot.biosNetboot boot.uefiNetboot kexec
