From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build relibc from source, enable linux builds
Date: Mon, 09 Aug 2021 14:30:34 +0000
Message-ID: <93661.c895273496@nixpkgs.nixlore.dev>
In-Reply-To: <93661@nixpkgs.nixlore.dev>
References: <93661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93661#issuecomment-895273496
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added `lib.platforms.linux` to `meta.platforms` and `relibc` just builds fine. Am I overseeing something or could I open a PR and close this issue?
