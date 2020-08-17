From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for fontconfig-conf fails on unstable
Date: Mon, 17 Aug 2020 19:48:38 +0000
Message-ID: <95685.c675077281@nixpkgs.nixlore.dev>
In-Reply-To: <95685@nixpkgs.nixlore.dev>
References: <95685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95685#issuecomment-675077281
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failure as romildo if I set `fonts.fontconfig.includeUserConf` to `false`. If I set it to `true`... https://github.com/NixOS/nixpkgs/issues/95712
