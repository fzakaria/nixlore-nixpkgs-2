From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.ruby-terminfo: 0.1.1 -> 0.2
Date: Sun, 03 Jul 2022 11:48:54 +0000
Message-ID: <179928.c1173067393@nixpkgs.nixlore.dev>
In-Reply-To: <179928@nixpkgs.nixlore.dev>
References: <179928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179928#issuecomment-1173067393
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a patch to force using 0.2. I was looking for suitable commit that matches the gem (± releasing gem specific work) but it turns out none of them matches. So I downloaded the gem, extracted it, taking diff against the commit tagged as ruby-terminfo-0.2.
