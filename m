From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: add shell completions
Date: Mon, 04 Sep 2023 21:12:48 +0000
Message-ID: <252783.c1705702543@nixpkgs.nixlore.dev>
In-Reply-To: <252783@nixpkgs.nixlore.dev>
References: <252783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252783#issuecomment-1705702543
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 the issue that prl-tools is provided as binary files which has hardcoded shell scripts. I did my best to reverse enginere it and to find some setup which works...

So, if you may avoid to touch it, I'll be very appricieted :) it was quite a challenge last time, and you may see that before I did it nix has lack of updated for years.
