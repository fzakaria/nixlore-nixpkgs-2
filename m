From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: audiofile-0.3.6: 13 advisories [7.8]
Date: Thu, 05 Nov 2020 05:13:15 +0000
Message-ID: <99733.c722146024@nixpkgs.nixlore.dev>
In-Reply-To: <99733@nixpkgs.nixlore.dev>
References: <99733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99733#issuecomment-722146024
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to fix this we need to apply the patches that Debian include in their notification here:
https://www.debian.org/security/2017/dsa-3814
