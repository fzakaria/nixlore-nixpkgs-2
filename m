From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.trivialBuild: add missing stdenv argument
Date: Tue, 26 Jan 2021 15:19:07 +0000
Message-ID: <110861.c767613970@nixpkgs.nixlore.dev>
In-Reply-To: <110861@nixpkgs.nixlore.dev>
References: <110861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110861#issuecomment-767613970
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `callPackage`, to avoid regressions in future refactorings.
