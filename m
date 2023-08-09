From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 09:38:11 +0000
Message-ID: <243758.c1670998050@nixpkgs.nixlore.dev>
In-Reply-To: <243758@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#issuecomment-1670998050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now ofborg's evaluation even fails. Let's put things back to were they were, were things mostly work. Cross compilation should be supported first by waf upstream, and I don't see it mentioned in the [waf book](https://waf.io/book/), so perhaps we should mention that in the documentation as well.
