From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix initrd in menu entries for probed systems
Date: Mon, 05 Sep 2022 12:42:01 +0000
Message-ID: <189657.c1236962611@nixpkgs.nixlore.dev>
In-Reply-To: <189657@nixpkgs.nixlore.dev>
References: <189657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189657#issuecomment-1236962611
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be good to add a comment saying to remove this patch once a new release is cut, but otherwise LGTM.

Not needed, because with a new release this patch will not apply anymore (it will fail), and we will know that it should be removed.
