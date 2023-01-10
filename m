From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 2.5.16 -> 2.6.3
Date: Tue, 10 Jan 2023 12:53:08 +0000
Message-ID: <206222.c1377214416@nixpkgs.nixlore.dev>
In-Reply-To: <206222@nixpkgs.nixlore.dev>
References: <206222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206222#issuecomment-1377214416
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is with `nixpkgs-review` that marks it as broken, but the only problematic component would be Electron for being insecure. But I edited the file manually with your changes and was able to build it with no issues.
