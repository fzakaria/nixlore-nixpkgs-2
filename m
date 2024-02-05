From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync: sync does not work due to problem regarding /etc/mtab
Date: Mon, 05 Feb 2024 09:17:49 +0000
Message-ID: <258359.c1926534783@nixpkgs.nixlore.dev>
In-Reply-To: <258359@nixpkgs.nixlore.dev>
References: <258359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258359#issuecomment-1926534783
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could someone bisect what caused this issue in the first place?

It seems highly related to bubblewrap, so not many people can do that digging. I am looking into it, but I only started to get familiar with the bubblewarp code in nixpkgs.
