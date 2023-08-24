From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/gear: 23.04.3 -> 23.08.0
Date: Thu, 24 Aug 2023 14:59:37 +0000
Message-ID: <251163.c1691848786@nixpkgs.nixlore.dev>
In-Reply-To: <251163@nixpkgs.nixlore.dev>
References: <251163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251163#issuecomment-1691848786
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Arianna being a part of KDE Gear now, https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/arianna/default.nix should probably be replaced with an alias to this one to avoid having two slightly different derivations for the same thing.
