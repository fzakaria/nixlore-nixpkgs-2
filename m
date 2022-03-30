From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F4_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F6?=
Date: Wed, 30 Mar 2022 15:00:37 +0000
Message-ID: <165021.c1083250056@nixpkgs.nixlore.dev>
In-Reply-To: <165021@nixpkgs.nixlore.dev>
References: <165021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165021#issuecomment-1083250056
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox in this particular case no special hardware is required, we could have caught the error just by evaluating the out paths, without actually building the packages
