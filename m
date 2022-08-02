From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagent: 0.14.4 -> 0.14.5
Date: Tue, 02 Aug 2022 17:38:20 +0000
Message-ID: <182682.r1059153693@nixpkgs.nixlore.dev>
In-Reply-To: <182682@nixpkgs.nixlore.dev>
References: <182682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182682#pullrequestreview-1059153693
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm no maintainer, but I'm testing this here, and it's working fine. Notably, this fixes `trezor-gpg-agent`, which requires this version and is broken since #181364 
It'd be great if someone could merge this.

Reviewed-by: andrevmatos <andrevmatos@users.noreply.github.com>
