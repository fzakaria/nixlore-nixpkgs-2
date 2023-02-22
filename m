From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: Fix build by downgrading flatbuffers
Date: Wed, 22 Feb 2023 00:15:13 +0000
Message-ID: <217599.c1439257548@nixpkgs.nixlore.dev>
In-Reply-To: <217599@nixpkgs.nixlore.dev>
References: <217599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217599#issuecomment-1439257548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, fails to build with gcc12 on x86_64-linux. This package seriously needs an update.
