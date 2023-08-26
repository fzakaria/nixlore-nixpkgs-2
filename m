From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.10.5 -> 1.10.6
Date: Sat, 26 Aug 2023 01:14:36 +0000
Message-ID: <251377.c1694097510@nixpkgs.nixlore.dev>
In-Reply-To: <251377@nixpkgs.nixlore.dev>
References: <251377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251377#issuecomment-1694097510
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of using [`buildNpmPackage`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#buildnpmpackage-javascript-buildnpmpackage)? since upstream has a package.json https://github.com/mongodb-js/mongosh
