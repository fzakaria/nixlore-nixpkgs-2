From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Papirus-icon-theme LibreOffice Calc wrong icon
Date: Thu, 06 Jul 2023 05:29:40 +0000
Message-ID: <231862.c1623014200@nixpkgs.nixlore.dev>
In-Reply-To: <231862@nixpkgs.nixlore.dev>
References: <231862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231862#issuecomment-1623014200
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if I unpack the upstream tarball, it looks like the current upstream `Icon=` is actually `calc`?

(Note that I have zero clue about the `.desktop` entries for Libreoffice as I only ever launch it from command line)
