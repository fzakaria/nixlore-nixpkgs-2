From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: add ldflags
Date: Thu, 12 May 2022 13:19:14 +0000
Message-ID: <172692.r970835991@nixpkgs.nixlore.dev>
In-Reply-To: <172692@nixpkgs.nixlore.dev>
References: <172692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172692#pullrequestreview-970835991
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

For reference the Version is used when setting up a new key:

https://github.com/FiloSottile/yubikey-agent/blob/6d9db9c29100daacbe83e74653c79c94acc5958d/setup.go#L39

Result of `nixpkgs-review pr 172692` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yubikey-agent

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
