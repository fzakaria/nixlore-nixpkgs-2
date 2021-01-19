From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 98: samba-4.13.3: 2 advisories [8.8]
Date: Tue, 19 Jan 2021 18:06:35 +0000
Message-ID: <109219.c763021946@nixpkgs.nixlore.dev>
In-Reply-To: <109219@nixpkgs.nixlore.dev>
References: <109219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109219#issuecomment-763021946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus These are false positives. They affect samba<4.7.6. See https://www.samba.org/samba/security/CVE-2018-1050.html and https://www.samba.org/samba/security/CVE-2018-1057.html.
