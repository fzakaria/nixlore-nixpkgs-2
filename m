From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeself: disable tests for now, working around #110149
Date: Tue, 06 Jul 2021 08:46:42 +0000
Message-ID: <129412.c874578916@nixpkgs.nixlore.dev>
In-Reply-To: <129412@nixpkgs.nixlore.dev>
References: <129412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129412#issuecomment-874578916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real fix isn't needed to unblock channels, but I added it into the same PR anyway, as I can't see why wait with it.
