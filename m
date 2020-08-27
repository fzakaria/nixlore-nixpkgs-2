From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc doesn't build on Raspberry Pi 4
Date: Thu, 27 Aug 2020 10:53:13 +0000
Message-ID: <96154.c681874949@nixpkgs.nixlore.dev>
In-Reply-To: <96154@nixpkgs.nixlore.dev>
References: <96154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96154#issuecomment-681874949
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should get fixed once https://github.com/NixOS/nixpkgs/pull/96272 gets merged. However, the root cause isn't easy to fix, so the tests are likely to stay disabled for a while. I wonder what should be done for this issue.
