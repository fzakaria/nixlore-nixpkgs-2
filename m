From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `python3Packages.ambee` package
Date: Sat, 12 Jun 2021 15:32:59 +0000
Message-ID: <126677.c860069244@nixpkgs.nixlore.dev>
In-Reply-To: <126677@nixpkgs.nixlore.dev>
References: <126677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126677#issuecomment-860069244
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860067586, we should set `meta.hydraPlatforms = [];` until the upstream license is changed per https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860066627
