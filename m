From: "ymtszw" <ymtszw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Erlang R24 to 24.3.4.2
Date: Tue, 19 Jul 2022 18:05:36 +0000
Message-ID: <182118.c1189396876@nixpkgs.nixlore.dev>
In-Reply-To: <182118@nixpkgs.nixlore.dev>
References: <182118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182118#issuecomment-1189396876
X-GitHub-Login: ymtszw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another advice I want to hear is, should we provide other 24.x versions in-between?
In the current branch, I have bumped R24 from 24.2 to 24.3.4.2 directly.
In our experience Erlang 24 was mostly free of serious bugs between patches and builds, but some may find breaking change when advancing to 24.3.4.2
