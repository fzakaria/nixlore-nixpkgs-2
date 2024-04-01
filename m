From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Mon, 01 Apr 2024 20:01:01 +0000
Message-ID: <218721.c2030463194@nixpkgs.nixlore.dev>
In-Reply-To: <218721@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#issuecomment-2030463194
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of those options are possible/required multiple times in a network file. e.g. `hierarchyTokenBucketClassConfig`
