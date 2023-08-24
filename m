From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-utils: copy from qemu_kvm, not qemu
Date: Thu, 24 Aug 2023 14:14:58 +0000
Message-ID: <251046.r1593721420@nixpkgs.nixlore.dev>
In-Reply-To: <251046@nixpkgs.nixlore.dev>
References: <251046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251046#pullrequestreview-1593721420
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, and it is indeed a much smaller build (on my desktop, went from 4m before this commit to 1m13s on this commit). Also confirmed that the closure size didn't change.

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
