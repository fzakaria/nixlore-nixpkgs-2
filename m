From: "ArtixBTW" <ArtixBTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Sun, 18 Dec 2022 02:43:02 +0000
Message-ID: <204031.c1356640269@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1356640269
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wayland at least, screen sharing crashes on the `electron` package (which uses v22) but works on the `electron_21` package, this was tested on v3.10.2.
