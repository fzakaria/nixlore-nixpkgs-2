From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F6_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F5?=
Date: Wed, 30 Mar 2022 18:04:40 +0000
Message-ID: <166359.c1083451112@nixpkgs.nixlore.dev>
In-Reply-To: <166359@nixpkgs.nixlore.dev>
References: <166359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166359#issuecomment-1083451112
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Yeah, I think that makes a lot of sense. The only reason I can think of to keep it around is for users with overlays overriding cudatoolkit_11 to be a compatible version. But o/w I agree; let's just get rid of it!
