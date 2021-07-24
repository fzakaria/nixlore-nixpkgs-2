From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peek: settings can't be changed in the GUI
Date: Sat, 24 Jul 2021 00:00:38 +0000
Message-ID: <131281.c885967184@nixpkgs.nixlore.dev>
In-Reply-To: <131281@nixpkgs.nixlore.dev>
References: <131281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131281#issuecomment-885967184
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting `programs.dconf.enable = true` fixed it. And probably all the other bugs I've experienced of this nature.
