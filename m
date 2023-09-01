From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: typora
Date: Fri, 01 Sep 2023 01:05:22 +0000
Message-ID: <250200.c1701970144@nixpkgs.nixlore.dev>
In-Reply-To: <250200@nixpkgs.nixlore.dev>
References: <250200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250200#issuecomment-1701970144
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked, It seems to work fine with `steam-run`, so using buildFHSEnv should work.       
As https://github.com/NixOS/nixpkgs/issues/138329#issuecomment-1562284473 says, there's nothing preventing this from being present in nixpkgs, as long as it works.
