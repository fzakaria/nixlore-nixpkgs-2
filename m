From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: fix hash
Date: Sat, 26 Nov 2022 08:29:40 +0000
Message-ID: <202890.c1328005539@nixpkgs.nixlore.dev>
In-Reply-To: <202890@nixpkgs.nixlore.dev>
References: <202890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202890#issuecomment-1328005539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this fixes CVE-2019-16707 again.  The update raised version number and dropped the CVE patch without actually updating the sources...
