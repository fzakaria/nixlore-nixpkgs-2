From: "Ferdi265" <Ferdi265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipectl: 0.2.2 -> 0.3.0
Date: Wed, 19 Jan 2022 12:32:17 +0000
Message-ID: <155512.c1016422792@nixpkgs.nixlore.dev>
In-Reply-To: <155512@nixpkgs.nixlore.dev>
References: <155512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155512#issuecomment-1016422792
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Could it be that the last wl-mirror update that added pipectl as an optional dependency did not get backported? If that is so then this failure would make sense (no pipectl to cherrypick this commit into)
