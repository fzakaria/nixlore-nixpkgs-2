From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deltachat-desktop: build fails
Date: Thu, 27 Oct 2022 18:03:06 +0000
Message-ID: <195741.c1293883485@nixpkgs.nixlore.dev>
In-Reply-To: <195741@nixpkgs.nixlore.dev>
References: <195741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195741#issuecomment-1293883485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason to use 1.86 version of lib while pkgs.libdetachat is at 1.97.0?

1.86.0 is what version 1.30.1 of deltachat-desktop is compatible with: https://github.com/deltachat/deltachat-desktop/blob/v1.30.1/package.json#L87
