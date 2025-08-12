From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Tue, 12 Aug 2025 07:15:07 +0000
Message-ID: <208951.c3178005013@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3178005013
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that On Mac M4 Pro using the `nixos-unstable` i.e `85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054` I am facing issue that `pkgs.gitFull` is getting terminated by SIG 9 instantly.
