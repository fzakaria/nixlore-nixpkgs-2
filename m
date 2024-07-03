From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.vercel: it's not using the system Go for Go cloud functions on vercel dev
Date: Wed, 03 Jul 2024 12:55:00 +0000
Message-ID: <165857.c2206012817@nixpkgs.nixlore.dev>
In-Reply-To: <165857@nixpkgs.nixlore.dev>
References: <165857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165857#issuecomment-2206012817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also convert the package to using buildNpmPackage when fixing this issue.
