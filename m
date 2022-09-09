From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 09 Sep 2022 16:40:55 +0000
Message-ID: <187639.c1242208663@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1242208663
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've picked the best recent commit from trunk-combined to run as a baseline. I've pushed this commit as `python-test-refactoring-baseline` for reference, as well as `python-test-refactoring` for evaluation (which is in progress right now). Could you base this branch on that commit as well?

If that leads to conflicts, we can reconsider the choice of baseline commit.
