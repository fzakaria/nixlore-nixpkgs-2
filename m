From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2021-44228 (Apache log4j) tracking issue
Date: Wed, 27 Jul 2022 19:13:04 +0000
Message-ID: <150288.c1197258587@nixpkgs.nixlore.dev>
In-Reply-To: <150288@nixpkgs.nixlore.dev>
References: <150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150288#issuecomment-1197258587
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this. Packages should either be patched by now, otherwise they're likely to be orphaned and suffer from other issues as well.

In case of Solr it looks like it has plenty of vulnerability tags slapped onto it.
