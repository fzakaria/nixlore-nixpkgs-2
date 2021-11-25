From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pid1 crash fix
Date: Thu, 25 Nov 2021 11:40:59 +0000
Message-ID: <147354.c979132099@nixpkgs.nixlore.dev>
In-Reply-To: <147354@nixpkgs.nixlore.dev>
References: <147354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147354#issuecomment-979132099
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does rebasing the patches actually do anything? patches can be applied if the hunks have offsets.

Other than removing two patches it didn't seem to do anything, no; this was mostly done to make sure it applies (and some apply method fail on fuzz offset so I wasn't sure about this part)
Happy to remove the rebase noise
