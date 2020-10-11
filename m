From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: bolt-0.8: 2 advisories [6.1]
Date: Sun, 11 Oct 2020 08:10:04 +0000
Message-ID: <90760.c706667862@nixpkgs.nixlore.dev>
In-Reply-To: <90760@nixpkgs.nixlore.dev>
References: <90760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90760#issuecomment-706667862
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2020-4040: Not applicable, as the CVE describes a vulnerability in the [bolt CMS](https://bolt.cm/).  
  Neither the [bolt userspace daemon for Thunderbolt 3](https://gitlab.freedesktop.org/bolt/bolt) (`bolt` package) nor a [bolt database protocol implementation in Haskell](https://hackage.haskell.org/package/bolt) (`haskellPackages.bolt` package) is related to the CVE.
- CVE-2020-4041: Not applicable, as the CVE describes a vulnerability in the bolt CMS.
