From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap-unfree: init at 7.91
Date: Thu, 18 Feb 2021 02:13:41 +0000
Message-ID: <113381.c780991796@nixpkgs.nixlore.dev>
In-Reply-To: <113381@nixpkgs.nixlore.dev>
References: <113381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113381#issuecomment-780991796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a pressing need to be on the very latest version of nmap?

More definitions:

```
o Integrated over 800 service/version detection fingerprints submitted since
  August 2017. The signature count went up 1.8% to 11,878, including 17 new
  softmatches.  We now detect 1237 protocols from airmedia-audio, banner-ivu,
  and control-m to insteon-plm, pi-hole-stats, and ums-webviewer.  A
  significant number of submissions remain to be integrated in the next
  release.

o Integrated over 330 of the most-frequently-submitted IPv4 OS fingerprints
  since August 2017. Added 26 fingerprints, bringing the new total to 5,678.
  Additions include iOS 12 & 13, macOS Catalina & Mojave, Linux 5.4, FreeBSD
  13, and more.

o Integrated all 67 of your IPv6 OS fingerprint submissions from August 2017 to
  September 2020. Added new groups for FreeBSD 12, Linux 5.4, and Windows 10,
  and consolidated several weak groups to improve classification accuracy.
```

> Personally I'd rather wait a little bit longer while the licensing situation is still unclear.

Everyone who would like to just wait a little longer can do that on the free nmap. No one is forced or nignaged to update to the unfree version and nothing gets broken. If you want the latest nmap you have the option now which I really appreciate.
