From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 18:28:43 +0000
Message-ID: <174239.c1136297229@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136297229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the best option for Nixpkgs is having something like `twisted.withPackages` that generates `dropin.cache`.
