From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.psutil` is causing segfaults on darwin
Date: Sat, 20 Nov 2021 14:01:30 +0000
Message-ID: <146760.c974654512@nixpkgs.nixlore.dev>
In-Reply-To: <146760@nixpkgs.nixlore.dev>
References: <146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146760#issuecomment-974654512
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~That is an interesting data point, because I'm quite certain that our `aarch64-darwin` uses a much newer SDK version.~

Hold on, I think we've miscommunicated, the pip method works for me too - I suppose listing it as the expected behaviour is unclear. Let me reword.
