From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically update nodePackages
Date: Tue, 07 Feb 2023 00:23:02 +0000
Message-ID: <112831.c1419982897@nixpkgs.nixlore.dev>
In-Reply-To: <112831@nixpkgs.nixlore.dev>
References: <112831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112831#issuecomment-1419982897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever node-packages is a problem for you, the package should be converted to ``buildNpmPackage``.
