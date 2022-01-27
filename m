From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Thu, 27 Jan 2022 09:14:10 +0000
Message-ID: <156974.c1022998866@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1022998866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunate that the rebuild is large, so it's not so easy to test.  It would be nice to get confirmation that known regressions really do get fixed by this.
