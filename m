From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano-wallet: 20.0 -> 21.3
Date: Sat, 20 Mar 2021 09:56:47 +0000
Message-ID: <116780.c803282035@nixpkgs.nixlore.dev>
In-Reply-To: <116780@nixpkgs.nixlore.dev>
References: <116780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116780#issuecomment-803282035
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Do you mean this: https://github.com/NixOS/nixpkgs/pull/116780/checks?check_run_id=2146441484

It just seems to timeout. It really takes a long time to build nano-wallet. On my machines about 30-40min I guess. So, I suppose, it might timeout because of 3600s limit. Not sure, but that's how it looks to me. Can't see any real failure, just a timeout.
