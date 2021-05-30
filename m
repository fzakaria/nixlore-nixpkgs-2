From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saml2aws: 2.28.0 -> 2.30.0
Date: Sun, 30 May 2021 06:34:33 +0000
Message-ID: <124860.c850950398@nixpkgs.nixlore.dev>
In-Reply-To: <124860@nixpkgs.nixlore.dev>
References: <124860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124860#issuecomment-850950398
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still has an issue with `buildFlagsArray` not being correctly set, I guess?
This is besides trying to get it to build on OS X, which is why the original 2.28.0 -> 2.28.1 failed
