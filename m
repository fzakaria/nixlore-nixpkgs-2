From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 14:46:19 +0000
Message-ID: <108765.c756792524@nixpkgs.nixlore.dev>
In-Reply-To: <108765@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#issuecomment-756792524
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cideM Hmm, yeah that is quite annoying.

Why don't you just update this PR to mark `dhall-json` as `dontCheck`?  That is probably the easiest thing to do to get it built here in nixpkgs.
