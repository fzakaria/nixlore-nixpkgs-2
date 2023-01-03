From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker error for atomic functions on aarch64-linux
Date: Tue, 03 Jan 2023 17:40:04 +0000
Message-ID: <201254.c1370049769@nixpkgs.nixlore.dev>
In-Reply-To: <201254@nixpkgs.nixlore.dev>
References: <201254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201254#issuecomment-1370049769
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a long-standing build problem in `nixpkgs` bootstrap process. We'll try to address it in https://github.com/NixOS/nixpkgs/issues/208412.
