From: "rtevans01" <rtevans01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash fails to launch AqBanking wizard
Date: Mon, 28 Feb 2022 06:34:24 +0000
Message-ID: <107213.c1053936080@nixpkgs.nixlore.dev>
In-Reply-To: <107213@nixpkgs.nixlore.dev>
References: <107213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107213#issuecomment-1053936080
X-GitHub-Login: rtevans01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue seems to be related to this [upstream bug](https://github.com/flathub/org.gnucash.GnuCash/issues/37) and in my case was resolved by removing the `~/.aqbanking` directory. Closing...

That worked for me! Thanks!
