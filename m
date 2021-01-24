From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sun, 24 Jan 2021 17:05:15 +0000
Message-ID: <110545.c766395220@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766395220
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also fixed `spacegun` by implementing a workaround that checks out the Git repo and uses the `package-lock.json` file.

I believe there are no impediments anymore in getting this PR integrated.
