From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Perl with GDBM
Date: Tue, 19 Oct 2021 20:03:27 +0000
Message-ID: <142105.r783729988@nixpkgs.nixlore.dev>
In-Reply-To: <142105@nixpkgs.nixlore.dev>
References: <142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142105#pullrequestreview-783729988
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM
- Built OK on linux_x64
- Tested basic usage of GDBM_File
- Built/tested OK `pkgsCross.aarch64-multiplatform.perl`
