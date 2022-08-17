From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krunvm: add support for darwin
Date: Wed, 17 Aug 2022 05:40:15 +0000
Message-ID: <187003.c1217485294@nixpkgs.nixlore.dev>
In-Reply-To: <187003@nixpkgs.nixlore.dev>
References: <187003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187003#issuecomment-1217485294
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And in general, why use prebuilt binaries, it shouldn't be that hard to build a linux kernel on darwin with nixpkgs.

It will require the user to create a case sensitive volume and build linux on top of that.
