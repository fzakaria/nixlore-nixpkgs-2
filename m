From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Mon, 22 Aug 2022 14:44:53 +0000
Message-ID: <183712.c1222463052@nixpkgs.nixlore.dev>
In-Reply-To: <183712@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#issuecomment-1222463052
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Would it perhaps be better/more consistent to use the same `runCommand` invocation and explanation comment that the other packages you linked do for libproc? (Is there a reason you didn't do that? Was it because yours was shorter or because it didn't work or something? (Just curious, yours does work :))

I agree, so I incorporated the implied suggestion in the version committed as 85681b372e96b071f6f85d0f63d9d38111ef2f8f.
