From: "lunalunaa" <lunalunaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications icon missing and theme broken
Date: Fri, 06 Nov 2020 13:04:38 +0000
Message-ID: <103016.c723070310@nixpkgs.nixlore.dev>
In-Reply-To: <103016@nixpkgs.nixlore.dev>
References: <103016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103016#issuecomment-723070310
X-GitHub-Login: lunalunaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing the option `programs.qt5ct.enable` the issue resolves. I don't know if I should close this issue because it now seems  `qt5ct` is breaking KDE icons and themes.
