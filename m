From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Don't error out on changes files warning
Date: Sat, 19 Nov 2022 19:26:28 +0000
Message-ID: <201912.c1320952840@nixpkgs.nixlore.dev>
In-Reply-To: <201912@nixpkgs.nixlore.dev>
References: <201912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201912#issuecomment-1320952840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should alter the package in a way that doesn't agree with upstream's documentation. I'd rather fix this in the NixOS module.
