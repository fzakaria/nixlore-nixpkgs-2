From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Fri, 29 Apr 2022 14:58:35 +0000
Message-ID: <170654.c1113420509@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1113420509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. Is http3 support important at this time? I think it is pretty safe to assume that all websites support at least http1.1 or http2 in addition to http3 at this time. If someone else wants to make the call feel free but I don't want to block openssl security fixes by using a fork just for http3 support.
