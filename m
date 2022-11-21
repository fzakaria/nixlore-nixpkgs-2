From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyext: fix build for python 3.11
Date: Mon, 21 Nov 2022 01:41:39 +0000
Message-ID: <201012.c1321331219@nixpkgs.nixlore.dev>
In-Reply-To: <201012@nixpkgs.nixlore.dev>
References: <201012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201012#issuecomment-1321331219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is only used in protobuf which does not seem to require it anymore. Let me try dropping it entirely.
