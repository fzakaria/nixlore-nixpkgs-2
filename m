From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 110: sssd-2.6.0: 1 advisory [8.8]
Date: Tue, 18 Jan 2022 13:29:48 +0000
Message-ID: <155351.c1015413878@nixpkgs.nixlore.dev>
In-Reply-To: <155351@nixpkgs.nixlore.dev>
References: <155351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155351#issuecomment-1015413878
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.6.0 fixes CVE-2021-3621
https://sssd.io/release-notes/sssd-2.6.0.html

21.11 has 2.6.0, which is unaffected. Should 185e6a477ad5540c110e9c631a8a93cfa40d8b8a be backported to 21.05?
