From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sun, 24 Jan 2021 17:41:57 +0000
Message-ID: <110545.c766400850@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766400850
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk Judging from the kind of error, I think it's safe to conclude that it was already broken on darwin. I'm pretty sure that a change in the generator could not have caused this.
