From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: slic3r-1.3.0: 2 advisories [5.5]
Date: Wed, 31 Dec 2025 09:42:29 +0000
Message-ID: <160711.c3701845563@nixpkgs.nixlore.dev>
In-Reply-To: <160711@nixpkgs.nixlore.dev>
References: <160711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160711#issuecomment-3701845563
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`slic3r` was dropped in https://github.com/NixOS/nixpkgs/pull/436907.

We have `super-slicer` and `pruse-slicer` forks.
I've seen some patches for the latter, but not sure how many vulnerabilities are still unfixed:
- https://nvd.nist.gov/vuln/detail/CVE-2020-28594
- https://nvd.nist.gov/vuln/detail/CVE-2020-28595
- https://nvd.nist.gov/vuln/detail/CVE-2020-28596
- https://nvd.nist.gov/vuln/detail/CVE-2020-28598
