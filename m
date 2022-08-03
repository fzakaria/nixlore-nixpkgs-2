From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tpm2-pytss: propagate setuptools-scm, fixes build of tpm2-pkcs11
Date: Wed, 03 Aug 2022 12:46:29 +0000
Message-ID: <183798.c1203904216@nixpkgs.nixlore.dev>
In-Reply-To: <183798@nixpkgs.nixlore.dev>
References: <183798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183798#issuecomment-1203904216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Propagate `setuptools-scm`:  I'm not sure if this is the correct fix

Unless they do something really sketchy it is not.

What is the actually error you got and try to fix with setuptools-scm movage? Maybe just setuptools is missing?
