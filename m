From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 100: glib-2.66.4: 2 advisories [7.5]
Date: Fri, 23 Apr 2021 17:40:52 +0000
Message-ID: <116873.c825814255@nixpkgs.nixlore.dev>
In-Reply-To: <116873@nixpkgs.nixlore.dev>
References: <116873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116873#issuecomment-825814255
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer patching glib in older releases if this approach is feasible. Marking glib as vulnerable would break a ton of package in the default configuration.
