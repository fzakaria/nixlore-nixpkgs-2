From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Fri, 15 Apr 2022 12:36:11 +0000
Message-ID: <167785.c1100080099@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1100080099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating please remember to rollback your workarounds, especially if you reduced the sandbox level as advised in https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094071798 or if you disabled the sandbox entirely using `MOZ_DISABLE_CONTENT_SANDBOX`.
