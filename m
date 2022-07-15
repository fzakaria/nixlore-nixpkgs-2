From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Fri, 15 Jul 2022 10:28:33 +0000
Message-ID: <131353.c1185409689@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-1185409689
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-886096127 is the best option.

Besides, byobu has a mode where new ssh interactive logins land in a new byobu session automatically (enabled imperatively by `byobu-enable`). It'd be great to be able to set that as a NixOS option, as a default for all users.
