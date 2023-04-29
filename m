From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot` not working in an `lxd` container
Date: Sat, 29 Apr 2023 11:33:38 +0000
Message-ID: <228764.c1528767746@nixpkgs.nixlore.dev>
In-Reply-To: <228764@nixpkgs.nixlore.dev>
References: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764#issuecomment-1528767746
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking and confirming @cdepillabout!

I'm not sure the answer lies in the `switch-to-configuration` script... but it is somewhere down that path so I'll ping our expert @dasJ in case they can take a look and provide any useful insight.

I'm also not exactly sure who else to ping specifically about this... so I'll just ping some random people who know a fair bit about the lower levels of NixOS in case they can provide any insight 🤷‍♂️ 

ping @infinisil @Mic92 @roberth
