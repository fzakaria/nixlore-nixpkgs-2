From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.15.3 -> 4.15.5
Date: Tue, 01 Feb 2022 17:15:48 +0000
Message-ID: <157709.c1027089341@nixpkgs.nixlore.dev>
In-Reply-To: <157709@nixpkgs.nixlore.dev>
References: <157709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157709#issuecomment-1027089341
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any particular reason for targeting `staging` and not at least `staging-next`?  I thought it's normally a relatively small rebuild, e.g. https://github.com/NixOS/nixpkgs/pull/154571

EDIT: the same applies for `release-21.11` instead of `staging-21.11`.
