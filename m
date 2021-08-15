From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.6.8 -> 0.6.9
Date: Sun, 15 Aug 2021 14:06:22 +0000
Message-ID: <133857.c899056224@nixpkgs.nixlore.dev>
In-Reply-To: <133857@nixpkgs.nixlore.dev>
References: <133857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133857#issuecomment-899056224
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got exactly that same failure on nixos.
Perhaps the test is flaky ?
I've opened an issue upstream
https://github.com/awslabs/aws-c-common/issues/834
That test has been flaky for a while. Hopefully this can shed some light on it.
