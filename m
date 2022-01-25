From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Tue, 25 Jan 2022 22:54:22 +0000
Message-ID: <154238.c1021684492@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#issuecomment-1021684492
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minigalaxy is really fast to rebuild because it's a few python files to bundle, I think we can afford rebuilding it entirely in case of change, a wrapper would just add more maintenance and complexity.
