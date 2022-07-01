From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: crashes on nft conntrack rules: "double free detected"
Date: Fri, 01 Jul 2022 16:13:40 +0000
Message-ID: <175684.c1172503844@nixpkgs.nixlore.dev>
In-Reply-To: <175684@nixpkgs.nixlore.dev>
References: <175684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175684#issuecomment-1172503844
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for looking into this!

Does this mean the rules are actually fine, and it's just `iptables` not handling them correctly? Or are the rules also wrong?
