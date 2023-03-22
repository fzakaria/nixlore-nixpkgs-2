From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Wed, 22 Mar 2023 11:10:33 +0000
Message-ID: <215109.c1479367608@nixpkgs.nixlore.dev>
In-Reply-To: <215109@nixpkgs.nixlore.dev>
References: <215109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109#issuecomment-1479367608
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it can, @doronbehar, and I pushed an appropriate change for the removal.

For reference here are links to the upstream source showing the comment and commented code:
* [GnuPG 2.4](https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=blob;f=dirmngr/http.c;h=20f71f61bf9f59f259710506ff0557af9452fb37;hb=9f27e448bf1f825906f3c53e3428087d34bbd8fc#l798)
* [GnuPG 2.2](https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=blob;f=dirmngr/http.c;h=946234ea6a430b5e16ee4e736c61e2398786bbb8;hb=da044776311e2951e1deea696939346123bde029#l769)
