From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi's urllib3 might be vulnerable to CVE-2021-33503
Date: Sat, 04 Jun 2022 20:48:30 +0000
Message-ID: <176270.c1146683725@nixpkgs.nixlore.dev>
In-Reply-To: <176270@nixpkgs.nixlore.dev>
References: <176270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176270#issuecomment-1146683725
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to override specific plugins?
There wouldn't be much to maintain if you just use `python3Packages.urllib3`.
