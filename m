From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 3.3.8 -> 3.7.3
Date: Mon, 13 Feb 2023 18:05:48 +0000
Message-ID: <215754.c1428417188@nixpkgs.nixlore.dev>
In-Reply-To: <215754@nixpkgs.nixlore.dev>
References: <215754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215754#issuecomment-1428417188
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilice Yes, this is an upstream problem. Google is not packing the flutter correctly for arm64. We can wait until a new stable version comes out with a fixed package, but it is unknown how quickly they will solve this problem.
