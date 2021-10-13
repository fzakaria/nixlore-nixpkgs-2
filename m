From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 13 Oct 2021 21:41:00 +0000
Message-ID: <122420.c942742312@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-942742312
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you all think this patch is ready for submission upstream? (@mroi in particular)
I did run the patch against QEMU's `scripts/checkpatch.pl` and it had some formatting change suggestions, mostly to comment style. I can submit a revised patch (with those reformatted commits and the subsequent signed off by) to qemu-devel (which means it'll also cc @mroi and the original author).
