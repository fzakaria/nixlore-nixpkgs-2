From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Sat, 09 Apr 2022 22:07:45 +0000
Message-ID: <167785.c1094131897@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094131897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this works is because the stable channel uses glibc 2.33, so a good workaround indeed.
