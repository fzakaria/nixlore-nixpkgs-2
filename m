From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Storage issues on XPS 15 9560 due to kernel regression; failing cryptsetup
Date: Fri, 22 Sep 2023 07:46:03 +0000
Message-ID: <253418.c1730960458@nixpkgs.nixlore.dev>
In-Reply-To: <253418@nixpkgs.nixlore.dev>
References: <253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253418#issuecomment-1730960458
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep I just compiled that patch now that I fixed my desktop computer, going to test it tomorrow.

For reference, the patch is this one (you may have crlf related problems after downloading the raw version of the message and `git am`): https://lore.kernel.org/lkml/37b1afb997f14946a8784c73d1f9a4f5@realtek.com/
