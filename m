From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: cosign-1.3.0: 1 advisory [3.3]
Date: Thu, 31 Mar 2022 20:22:55 +0000
Message-ID: <166626.c1085065323@nixpkgs.nixlore.dev>
In-Reply-To: <166626@nixpkgs.nixlore.dev>
References: <166626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166626#issuecomment-1085065323
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I tried to backport only the fix but it is not straightforward. I did not feel comfortable moving forward with a heavily customized patch since it could lead to more serious issues than the existing one.
