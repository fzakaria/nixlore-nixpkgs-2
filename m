From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvisor does not build
Date: Thu, 20 May 2021 09:43:14 +0000
Message-ID: <123785.c844922727@nixpkgs.nixlore.dev>
In-Reply-To: <123785@nixpkgs.nixlore.dev>
References: <123785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123785#issuecomment-844922727
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, the gvisor version is outdated _and_ using Go 1.14 which raises a completely different set of problems. See https://github.com/NixOS/nixpkgs/issues/123601
