From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] samba: 4.17.7 -> 4.17.10
Date: Thu, 03 Aug 2023 12:30:47 +0000
Message-ID: <246092.c1663899464@nixpkgs.nixlore.dev>
In-Reply-To: <246092@nixpkgs.nixlore.dev>
References: <246092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246092#issuecomment-1663899464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it looks like just a parallel-make issue.  It was just weird that it reproduced 3/3 suddenly and I was missing the "cannot find" line.
