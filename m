From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Sun, 03 Jul 2022 11:25:41 +0000
Message-ID: <179314.c1173063913@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1173063913
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the curl vulnerability tracker https://curl.se/docs/vulnerabilities.html (:heart: maintainer :heart:), the outstanding CVEs are:

https://curl.se/docs/CVE-2022-32205.html
https://curl.se/docs/CVE-2022-32206.html
https://curl.se/docs/CVE-2022-32207.html
https://curl.se/docs/CVE-2022-32208.html

I'll take a look into the backport if nobody's already started.
