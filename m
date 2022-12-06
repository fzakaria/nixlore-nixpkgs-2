From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 4.1.0 -> 4.1.1
Date: Tue, 06 Dec 2022 19:25:54 +0000
Message-ID: <201678.c1339879649@nixpkgs.nixlore.dev>
In-Reply-To: <201678@nixpkgs.nixlore.dev>
References: <201678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201678#issuecomment-1339879649
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused a build failure in openscad/cgal.

Looks like there is a patch but not a fixed release. https://github.com/CGAL/cgal/issues/7064
