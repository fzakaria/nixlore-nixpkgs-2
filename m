From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to customize manim's LaTeX package
Date: Tue, 09 Jan 2024 15:18:18 +0000
Message-ID: <249566.c1883245208@nixpkgs.nixlore.dev>
In-Reply-To: <249566@nixpkgs.nixlore.dev>
References: <249566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249566#issuecomment-1883245208
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks a lot, this seems good enough for my need. And I guess I can specify `texliveInfraOnly =  texlive.combined.scheme-full;` if I don't want to worry about installed packages.
