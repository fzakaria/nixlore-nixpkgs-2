From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.24.4+k3s1 -> 1.25.0+k3s1
Date: Sun, 18 Sep 2022 23:19:19 +0000
Message-ID: <191332.c1250408465@nixpkgs.nixlore.dev>
In-Reply-To: <191332@nixpkgs.nixlore.dev>
References: <191332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191332#issuecomment-1250408465
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing that!

It's unfortunate that aarch64-linux tests fail, but I agree it's okay to merge this and fix that separately. I'm happy to look into it a bit as well using AWS's graviton instances, unless you want to own digging into those test failures?
