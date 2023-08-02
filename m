From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: markwhen CLI
Date: Wed, 02 Aug 2023 17:05:39 +0000
Message-ID: <246624.c1662612855@nixpkgs.nixlore.dev>
In-Reply-To: <246624@nixpkgs.nixlore.dev>
References: <246624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246624#issuecomment-1662612855
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream has a `package-lock.json` this should be pretty simple using `buildNpmPackage`.
