From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Source Sans Por font package renamed font breaking all referenes to it
Date: Wed, 09 Mar 2022 13:50:07 +0000
Message-ID: <157972.c1062940493@nixpkgs.nixlore.dev>
In-Reply-To: <157972@nixpkgs.nixlore.dev>
References: <157972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157972#issuecomment-1062940493
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I think, it would make sense to either reintroduce Pro fonts as a separate package, or include the older (Pro) version together with the new one (which is what [Archlinux is doing](https://github.com/archlinux/svntogit-packages/blob/packages/adobe-source-sans-fonts/trunk/PKGBUILD)).
> 
> If @ttuegel is interested, I can turn [my commit](https://github.com/wentasah/nixpkgs/commit/7a9a5af08d12df8c977f27962996f05e740058cb), which does the former, to a PR.

@wentasah I wasn't aware of the metrics changes. I think adding the older version back as a new package makes perfect sense, thank you!
