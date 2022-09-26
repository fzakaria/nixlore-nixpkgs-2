From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone fails to build
Date: Mon, 26 Sep 2022 21:21:08 +0000
Message-ID: <192056.c1258646491@nixpkgs.nixlore.dev>
In-Reply-To: <192056@nixpkgs.nixlore.dev>
References: <192056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192056#issuecomment-1258646491
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a PR here that fixes this issue and also makes it not download the already vendored dependencies again: https://github.com/NixOS/nixpkgs/pull/193093
