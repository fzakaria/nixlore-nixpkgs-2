From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to use the nix node SDK for pulumi ?
Date: Tue, 28 Feb 2023 15:39:52 +0000
Message-ID: <218815.c1448402412@nixpkgs.nixlore.dev>
In-Reply-To: <218815@nixpkgs.nixlore.dev>
References: <218815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218815#issuecomment-1448402412
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to check if this step https://github.com/pulumi/pulumi/commit/debb6fb53b6f9c892db425dd9598fe5674adc244 works correctly, will let you know. Maybe you have a leftover `npm install` ? with ` -v6 --logtostderr` you can see where it takes the plugins from
