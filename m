From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd: fix #132059
Date: Mon, 02 Aug 2021 21:30:47 +0000
Message-ID: <132458.c891348081@nixpkgs.nixlore.dev>
In-Reply-To: <132458@nixpkgs.nixlore.dev>
References: <132458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132458#issuecomment-891348081
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Looks good to me~~ (cross compiled using reproducer from #132059).

Thanks.

EDIT: the uImage case is fine, but the other case symlink is not.
