From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispy-doom: fixed CVE-2020-14983
Date: Sun, 05 Jul 2020 11:59:24 +0000
Message-ID: <92236.c653879851@nixpkgs.nixlore.dev>
In-Reply-To: <92236@nixpkgs.nixlore.dev>
References: <92236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92236#issuecomment-653879851
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay added fetchpatch. When writing this I almost did this but forgot the pattern (almost used fetchurl lol)

Also would like to point out this is a security patch so this should be backported to at least 20.03.
