From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.path is very slow (20x slower hello package)
Date: Fri, 06 Dec 2024 09:34:20 +0000
Message-ID: <256640.c2522646480@nixpkgs.nixlore.dev>
In-Reply-To: <256640@nixpkgs.nixlore.dev>
References: <256640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256640#issuecomment-2522646480
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this issue can be easily fixed. We have to be careful to not use it in nixpkgs.
