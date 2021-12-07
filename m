From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: 13.0.0 -> 13.1.0
Date: Tue, 07 Dec 2021 19:50:03 +0000
Message-ID: <149436.c988219163@nixpkgs.nixlore.dev>
In-Reply-To: <149436@nixpkgs.nixlore.dev>
References: <149436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149436#issuecomment-988219163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The release notes mention a bunch of dependencies are not necessary anymore (the cffi stuff). Can you update the deps?

Oops, I missed the removal of cffi with the previous update. And the dependency on setuptools was also dropped a while back.
