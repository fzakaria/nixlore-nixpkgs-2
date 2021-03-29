From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 15:57:28 +0000
Message-ID: <115368.c809498237@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809498237
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe that's because I'm not running KDE?

Please refer to the Nixpkgs manual [section](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) about packaging Qt applications, particularly the section labeled "Locating runtime dependencies" regarding `wrapQtAppsHook`.
