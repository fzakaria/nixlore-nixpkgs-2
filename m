From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sat, 03 Dec 2022 04:38:08 +0000
Message-ID: <204181.c1336051604@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336051604
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a test for this: `nixosTests.noto-fonts`, would you mind building the test to see if it reproduce?
