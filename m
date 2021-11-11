From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: ftp.pcre.org looks defunct
Date: Thu, 11 Nov 2021 21:14:00 +0000
Message-ID: <145546.c966629645@nixpkgs.nixlore.dev>
In-Reply-To: <145546@nixpkgs.nixlore.dev>
References: <145546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145546#issuecomment-966629645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hash is still ok?
> 
> It's possible. It's not generated code, but uploaded assets:
> 
>     * [PhilipHazel/pcre2@`pcre2-10.37` (release)](https://github.com/PhilipHazel/pcre2/releases/tag/pcre2-10.37)
> 
> 
> Though a simple TOFU check by breaking the hash can help verify.

Verified locally and it is the same hash.

Waiting for ofborg and then merging.
