From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: drop unused db
Date: Thu, 06 Jul 2023 09:07:15 +0000
Message-ID: <241755.c1623270438@nixpkgs.nixlore.dev>
In-Reply-To: <241755@nixpkgs.nixlore.dev>
References: <241755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241755#issuecomment-1623270438
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not much fun debugging on a 192 MB log file, but it seems that `libtiff` fails to build on `x86_64-linux`, which has little to do with this PR.
