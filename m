From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.44 -> 5.45
Date: Thu, 03 Aug 2023 22:41:49 +0000
Message-ID: <247040.c1664728746@nixpkgs.nixlore.dev>
In-Reply-To: <247040@nixpkgs.nixlore.dev>
References: <247040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247040#issuecomment-1664728746
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.file` fails some date comparison tests. Probably fixed by https://github.com/file/file/commit/218fdf813fd5ccecbb8887a1b62509cd1c6dd3a1
