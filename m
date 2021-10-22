From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: binance
Date: Fri, 22 Oct 2021 23:40:08 +0000
Message-ID: <142603.c950015481@nixpkgs.nixlore.dev>
In-Reply-To: <142603@nixpkgs.nixlore.dev>
References: <142603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142603#issuecomment-950015481
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, got it working. Needed to specify the Electron version (`electron_12`) and then indicate it on the `let...in`.

#142620
