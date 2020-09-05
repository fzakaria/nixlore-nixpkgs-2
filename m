From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 09:01:36 +0000
Message-ID: <97171.r483042350@nixpkgs.nixlore.dev>
In-Reply-To: <97171@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#pullrequestreview-483042350
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is there any reason to ever set `defaultPackages` to anything but an empty list? If "the default value or an empty list" are the only two valid options, should it maybe be a boolean in the first place?
