From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.0; iso639-lang: init at 2.1.0
Date: Tue, 26 Aug 2025 18:14:23 +0000
Message-ID: <248245.c3225223700@nixpkgs.nixlore.dev>
In-Reply-To: <248245@nixpkgs.nixlore.dev>
References: <248245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248245#issuecomment-3225223700
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gdinh, do you have any intention of reviving this PR?

I have [odmpy packaged in my repo](https://github.com/jfly/snow/blob/c0dcb08d70064ef631b87581c91c19bd3c58ac73/packages/odmpy/package.nix), but recently discovered that it's broken due to https://github.com/ping/odmpy/issues/78, which is fixed/worked around in [a fork](https://github.com/jordkh/odmpy). Seems like quite a mess :(
