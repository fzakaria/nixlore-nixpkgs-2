From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernels 2021-11-21
Date: Wed, 24 Nov 2021 12:01:24 +0000
Message-ID: <146868.c977811394@nixpkgs.nixlore.dev>
In-Reply-To: <146868@nixpkgs.nixlore.dev>
References: <146868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146868#issuecomment-977811394
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really mind whether or not it gets backported, but I'd like to not have it interfere with this update-script. So the other option is to exclude zen updates here to make sure these never break the backport-bot.
