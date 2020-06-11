From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ExtUtilsPkgConfig is broken on master
Date: Thu, 11 Jun 2020 03:49:16 +0000
Message-ID: <90084.c642389154@nixpkgs.nixlore.dev>
In-Reply-To: <90084@nixpkgs.nixlore.dev>
References: <90084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90084#issuecomment-642389154
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some tests are failing for `perlPackages.ExtUtilsPkgConfig`. Temporary workaround is to turn off tests for the package.
