From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Mon, 08 Aug 2022 06:02:36 +0000
Message-ID: <185183.c1207702140@nixpkgs.nixlore.dev>
In-Reply-To: <185183@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#issuecomment-1207702140
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With your changes, this fails now with:

```
rm: cannot remove 'test/tests.rs': No such file or directory
```
