From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS boot support is broken for Virtio drives with unassigned serial numbers
Date: Wed, 22 Mar 2023 17:17:25 +0000
Message-ID: <156897.c1479966240@nixpkgs.nixlore.dev>
In-Reply-To: <156897@nixpkgs.nixlore.dev>
References: <156897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156897#issuecomment-1479966240
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I get the point. Was there any specific motivation to make the defaults as restricted as they are at the moment? 

Also, maybe, the boot error message should mention this option?..

And, I guess, this option should be an array of strings.
