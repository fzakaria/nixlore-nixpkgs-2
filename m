From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka: use buildNpmPackage
Date: Tue, 31 Jan 2023 14:33:58 +0000
Message-ID: <213481.c1410466558@nixpkgs.nixlore.dev>
In-Reply-To: <213481@nixpkgs.nixlore.dev>
References: <213481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213481#issuecomment-1410466558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not much to it. Read through https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#buildnpmpackage-javascript-buildnpmpackage, compare the before/after output, check for functionality, that we don't ship the whole build tooling.
