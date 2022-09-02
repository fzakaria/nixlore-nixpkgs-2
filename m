From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale not found at init
Date: Fri, 02 Sep 2022 11:52:52 +0000
Message-ID: <188998.c1235406392@nixpkgs.nixlore.dev>
In-Reply-To: <188998@nixpkgs.nixlore.dev>
References: <188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188998#issuecomment-1235406392
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got this, too since yesterday or so. And ever since it occurred, unless I select an unaffected older generation in the boot manager, **I cannot unlock the disk encryption**. […]

#189075 fixes this for me. (No message about `locale` not being found and I can unlock disk encryption and thus boot my system.) :tada:
