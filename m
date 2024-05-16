From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: gnupg-1.4.23: 4 advisories [7.5]
Date: Thu, 16 May 2024 01:19:20 +0000
Message-ID: <90815.c2113731181@nixpkgs.nixlore.dev>
In-Reply-To: <90815@nixpkgs.nixlore.dev>
References: <90815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90815#issuecomment-2113731181
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2019-13050 resolved by [2.2.17](https://lists.gnupg.org/pipermail/gnupg-announce/2019q3/000439.html) / https://dev.gnupg.org/T4607 / https://github.com/NixOS/nixpkgs/pull/64538

CVE-2019-14855 resolved by #74215 / https://dev.gnupg.org/T4755

CVE-2015-1606 resolved by [2.1.2](https://lists.gnupg.org/pipermail/gnupg-announce/2015q1/000361.html) (theoretically #6315):
>  * gpg: Fixed DoS based on bogus and overlong key packets.
