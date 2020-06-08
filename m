From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing desktop file for ranger
Date: Mon, 08 Jun 2020 19:12:42 +0000
Message-ID: <89432.c640818464@nixpkgs.nixlore.dev>
In-Reply-To: <89432@nixpkgs.nixlore.dev>
References: <89432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89432#issuecomment-640818464
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmarcoux Yeah, then the desktop file should show up in the user profile. Either in `~/.nix-profile/share/applications` or in `/etc/profiles/per-user/$USER/share/applications`.
