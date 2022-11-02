From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: fix setup failure due to duplicate key
Date: Wed, 02 Nov 2022 19:45:43 +0000
Message-ID: <198706.c1301143685@nixpkgs.nixlore.dev>
In-Reply-To: <198706@nixpkgs.nixlore.dev>
References: <198706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198706#issuecomment-1301143685
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About not changing manual changes by the user, I expect the singleNode option to be a sign-off by the user to declarative configuration, so resetting changes when the option is set is pretty much what I want.

that's a reasonable argument. would like to wait until the openssl thing has blown over to test this change, if a few more days won't hurt.
