From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidjson: run tests
Date: Sun, 12 Jun 2022 11:50:10 +0000
Message-ID: <177249.c1153139973@nixpkgs.nixlore.dev>
In-Reply-To: <177249@nixpkgs.nixlore.dev>
References: <177249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177249#issuecomment-1153139973
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's better :). Only thing that is a bit weird to me is that the package is overridden to a different version, which kinda negates some of the benefits of unvendoring. I guess it's still useful to do wrt security or compatibility though.

In general, LGTM.
