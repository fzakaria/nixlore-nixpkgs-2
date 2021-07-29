From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.python*: disable LTO
Date: Thu, 29 Jul 2021 13:24:37 +0000
Message-ID: <131951.c889141420@nixpkgs.nixlore.dev>
In-Reply-To: <131951@nixpkgs.nixlore.dev>
References: <131951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131951#issuecomment-889141420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For static variant this might not be needed (`pkgsStatic.python3` built for me before this change), but maybe that doesn't matter.
