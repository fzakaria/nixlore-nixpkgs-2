From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography: Fix CVE-2020-25659
Date: Wed, 28 Oct 2020 19:01:44 +0000
Message-ID: <101929.c718144481@nixpkgs.nixlore.dev>
In-Reply-To: <101929@nixpkgs.nixlore.dev>
References: <101929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101929#issuecomment-718144481
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to create a separate issue to tackle these, and then we can manage the packages individually.

https://github.com/NixOS/nixpkgs/issues/101964

Filtered out the python2 packages, as there's not much we can do. Left the python3 packages (which shouldn't be affected) and applications.
