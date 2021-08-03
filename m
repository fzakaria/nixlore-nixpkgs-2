From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd: fix #132059
Date: Tue, 03 Aug 2021 07:06:09 +0000
Message-ID: <132458.c891592290@nixpkgs.nixlore.dev>
In-Reply-To: <132458@nixpkgs.nixlore.dev>
References: <132458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132458#issuecomment-891592290
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>@ius what's wrong with the other case?</s>

IIRC this is why I made `initrd` a file and `initrd$extension` a symlink, not the other way round.
