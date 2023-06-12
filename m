From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.polars: Fix build on darwin
Date: Mon, 12 Jun 2023 20:51:58 +0000
Message-ID: <237418.c1588080225@nixpkgs.nixlore.dev>
In-Reply-To: <237418@nixpkgs.nixlore.dev>
References: <237418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237418#issuecomment-1588080225
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.polars python3Packages.polars.passthru.tests
