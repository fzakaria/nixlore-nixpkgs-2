From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sat, 13 Aug 2022 21:10:03 +0000
Message-ID: <161805.c1214222954@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214222954
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that apparently can happen if you don’t/incorrectly specify meta

Thanks, that'll hopefully do the trick.

> IFD is prohibited

Oh yeah, right. I had removed yarn.lock but it's back in again now.
