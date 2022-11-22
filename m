From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_p11 broken in 22.11
Date: Tue, 22 Nov 2022 12:59:59 +0000
Message-ID: <202312.c1323642555@nixpkgs.nixlore.dev>
In-Reply-To: <202312@nixpkgs.nixlore.dev>
References: <202312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202312#issuecomment-1323642555
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's generally preferred to do basically everything through PRs, so some basic CI checks can run & maintainers can be pinged automatically. We can just self-merge though. I created #202345 containing your diff and adding a comment for explanation.
