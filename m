From: "jacobfoard" <jacobfoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.2.0 -> 6.3.2
Date: Fri, 18 Aug 2023 15:25:09 +0000
Message-ID: <249613.c1684079599@nixpkgs.nixlore.dev>
In-Reply-To: <249613@nixpkgs.nixlore.dev>
References: <249613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249613#issuecomment-1684079599
X-GitHub-Login: jacobfoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @uri-canva , I believe everything should be fixed up now. 

I'm not sure what's up with bazel-watcher on x86_64-darwin, but seems maybe unrelated since it's complaining about `bazel-5.4.1`? If you've got any insights on where to start, happy to dig in further.
