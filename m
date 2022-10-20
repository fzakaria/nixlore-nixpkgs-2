From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: strip any unrelated defsystem from the .asd
Date: Thu, 20 Oct 2022 06:14:35 +0000
Message-ID: <196818.c1284995379@nixpkgs.nixlore.dev>
In-Reply-To: <196818@nixpkgs.nixlore.dev>
References: <196818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196818#issuecomment-1284995379
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not good enough at AWK… does it check for slashy-ness? 

Also, we still need to build some of the slashy systems then? (Probably not all because of tests with too many deps?)
