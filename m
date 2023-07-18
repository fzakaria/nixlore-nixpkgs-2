From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Tue, 18 Jul 2023 10:52:38 +0000
Message-ID: <244007.c1639994316@nixpkgs.nixlore.dev>
In-Reply-To: <244007@nixpkgs.nixlore.dev>
References: <244007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244007#issuecomment-1639994316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need an update of any cli or package like thing in nodePackages consider moving it out and convert it to use buildNpmPackage
