From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krop fails on wayland
Date: Tue, 27 Jun 2023 23:21:44 +0000
Message-ID: <240219.c1610352539@nixpkgs.nixlore.dev>
In-Reply-To: <240219@nixpkgs.nixlore.dev>
References: <240219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240219#issuecomment-1610352539
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `libsForQt5.qt5.qtwayland` fixes this. Perhaps this should be added as dependency.
