From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: npmPackage.graphql-request
Date: Sat, 09 Nov 2024 06:27:57 +0000
Message-ID: <127523.c2466076320@nixpkgs.nixlore.dev>
In-Reply-To: <127523@nixpkgs.nixlore.dev>
References: <127523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127523#issuecomment-2466076320
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the JavaScript/NodeJS [package inclusion information](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs):

> As a rule of thumb, the package set should only provide end user software packages, such as command-line utilities. Libraries should only be added to the package set if there is a non-npm package that requires it.

I don't think this provides a CLI.
