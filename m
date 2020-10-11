From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Sun, 11 Oct 2020 03:03:38 +0000
Message-ID: <99572.r506139666@nixpkgs.nixlore.dev>
In-Reply-To: <99572@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#pullrequestreview-506139666
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You'll wanna set `meta.platforms` to whatever platforms this package is supposed to be available on, and you might wanna run this through `nixpkgs-fmt`. Do you think/know if those libraries are used in any other projects? LGTM otherwise.
