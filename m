From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Fri, 18 Jun 2021 21:53:51 +0000
Message-ID: <123318.c864292087@nixpkgs.nixlore.dev>
In-Reply-To: <123318@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#issuecomment-864292087
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the python-unstable branch is something we create when we need it, because it triggers build jobs over on hydra quite regularly. I could also have brought up the branch first and then have you rebase on top of it, but it was easier for me to just pick it.
