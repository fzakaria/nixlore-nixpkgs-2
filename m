From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Wed, 27 Jan 2021 15:03:20 +0000
Message-ID: <109585.c768346124@nixpkgs.nixlore.dev>
In-Reply-To: <109585@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#issuecomment-768346124
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the problem by rebasing a second time, and using `git push --force` to push the changes. I didn't use the force flag the first time, and that's probably why the commits didn't squash.
