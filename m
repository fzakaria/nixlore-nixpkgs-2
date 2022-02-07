From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Mon, 07 Feb 2022 17:41:46 +0000
Message-ID: <158018.c1031739311@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1031739311
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, ofBorg has some problems. I would guess there is some issue with this in nixpkgs which should be fixed before merging

Looks like it ran out of memory during execution (exit code 137).  I doubt this is something I can configure.  How should I proceed @Lassulus ?
