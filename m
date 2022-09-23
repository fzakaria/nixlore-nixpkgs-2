From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: remove duplicate C{C,XX}${role_post}
Date: Fri, 23 Sep 2022 06:41:11 +0000
Message-ID: <191134.c1255848644@nixpkgs.nixlore.dev>
In-Reply-To: <191134@nixpkgs.nixlore.dev>
References: <191134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191134#issuecomment-1255848644
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the current cutoff is 1000, but I failed to come up with a simple `master` or `staging` rule of thumb in https://github.com/NixOS/nixpkgs/pull/138052. I personally use 500+.
