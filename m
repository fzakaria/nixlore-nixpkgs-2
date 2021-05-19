From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby gems are not reproducible
Date: Wed, 19 May 2021 20:29:50 +0000
Message-ID: <123718.c844448781@nixpkgs.nixlore.dev>
In-Reply-To: <123718@nixpkgs.nixlore.dev>
References: <123718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123718#issuecomment-844448781
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the release-20.09 branch and there nokogiri is also not reproducible. Also same issue with dates in the path, but also some non-determinism in ordering of some text. Seems like a minor difference though.
