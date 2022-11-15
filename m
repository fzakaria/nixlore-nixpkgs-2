From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Tue, 15 Nov 2022 23:14:59 +0000
Message-ID: <198668.c1315996986@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1315996986
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure one is a great default either. Maybe a proper fix needs an auto option in nix for this which picks a reasonable default for both small systems and those with many cores.
