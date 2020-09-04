From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Better type deprecation messages
Date: Fri, 04 Sep 2020 19:07:41 +0000
Message-ID: <97114.c687329190@nixpkgs.nixlore.dev>
In-Reply-To: <97114@nixpkgs.nixlore.dev>
References: <97114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97114#issuecomment-687329190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I guess that's just because only a subset of `loaOf`'s functionality has been deprecated (the part about lists), while `string` has been deprecated because it has such a tempting name when it often isn't the right type. I don't think there's a problem with this.
