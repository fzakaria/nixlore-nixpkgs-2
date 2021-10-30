From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus-python: no module named gi
Date: Sat, 30 Oct 2021 08:58:41 +0000
Message-ID: <121077.c955176418@nixpkgs.nixlore.dev>
In-Reply-To: <121077@nixpkgs.nixlore.dev>
References: <121077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121077#issuecomment-955176418
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind it works now (also with nextcloud), I forgot the `gnome.` in the overlay where I overwrote the package from master. Thanks for fixing it!
