From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages: Make packages overridable
Date: Thu, 17 Dec 2020 02:54:39 +0000
Message-ID: <107044.c747170918@nixpkgs.nixlore.dev>
In-Reply-To: <107044@nixpkgs.nixlore.dev>
References: <107044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107044#issuecomment-747170918
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, Nixpkgs repository does not contain old PHP versions
but it is trivial with Nix to build them ourselves. We will be able to
use Cachix to avoid rebuilding them over and over again.

It sounds like you're going to publish this for broad use? I have a few internal applications I need to support still running `5.6` and this would be really nice... Would you mind sending me a ping when this is available?
