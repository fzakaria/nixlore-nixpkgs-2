From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram doesn't like '?' when using --prefix
Date: Tue, 22 Feb 2022 17:55:45 +0000
Message-ID: <161375.c1048062222@nixpkgs.nixlore.dev>
In-Reply-To: <161375@nixpkgs.nixlore.dev>
References: <161375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161375#issuecomment-1048062222
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! This was fixed in #159394, which is currently in the `staging` and `staging-next` branches. #161366 should put it in `master` and eventually `nixos-unstable`.
