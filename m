From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-datasets` build failure on x86_64-linux as of `a8de36a1`
Date: Wed, 23 Feb 2022 17:43:16 +0000
Message-ID: <161508.c1049042294@nixpkgs.nixlore.dev>
In-Reply-To: <161508@nixpkgs.nixlore.dev>
References: <161508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161508#issuecomment-1049042294
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the test runner was killed for some reason. I think this is likely a false positive.
