From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pipdeptree: 2.4.0 -> 2.5.0
Date: Tue, 21 Feb 2023 14:59:57 +0000
Message-ID: <217444.c1438631882@nixpkgs.nixlore.dev>
In-Reply-To: <217444@nixpkgs.nixlore.dev>
References: <217444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217444#issuecomment-1438631882
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably requires `pythonPath = propagatedBuildInput`, but previous bumps didn't do that. I guess it's safe to merge.
