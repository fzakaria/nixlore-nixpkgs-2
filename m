From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Fri, 02 Oct 2020 19:45:55 +0000
Message-ID: <99301.c702925137@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-702925137
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the `35q98` path outside of `nix-shell` too. I believe your system-wide rustup is somehow not up to date. I'm not sure how that could be happening.
