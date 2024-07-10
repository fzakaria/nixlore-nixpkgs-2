From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Wed, 10 Jul 2024 06:36:31 +0000
Message-ID: <252218.r2168156183@nixpkgs.nixlore.dev>
In-Reply-To: <252218@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#pullrequestreview-2168156183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this really have been added to `python3Packages`? That only makes sense if one ever used `import openusd`.
cc @amarshall
