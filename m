From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box2d: make src name independent
Date: Wed, 05 Jan 2022 07:27:07 +0000
Message-ID: <153567.c1005443838@nixpkgs.nixlore.dev>
In-Reply-To: <153567@nixpkgs.nixlore.dev>
References: <153567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153567#issuecomment-1005443838
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stupid question: isn't it a postUnpack thing not prePatch?

No, you haven't done `cd $sourceRoot` yet
