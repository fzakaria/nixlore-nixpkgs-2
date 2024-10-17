From: "InAnYan" <InAnYan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Thu, 17 Oct 2024 07:05:14 +0000
Message-ID: <153072.c2418729943@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-2418729943
X-GitHub-Login: InAnYan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this problem:

```
error: hash mismatch in fixed-output derivation '/nix/store/pb3zqkq8s1wabik28841i6kyax1hpfqr-nomachine_7.10.1_1_x86_64.tar.gz.drv':
	specified: sha256-alClFaNbQ76r8LukbygesWWXA5rx6VEzxK+bY5tOfO0=
	got:    sha256-Ba4kzbyj/MblReoqPyBg9nDhD/MP76T/dT+D7UP4nIE=
```
