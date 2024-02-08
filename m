From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Thu, 08 Feb 2024 10:03:27 +0000
Message-ID: <258392.c1933738225@nixpkgs.nixlore.dev>
In-Reply-To: <258392@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#issuecomment-1933738225
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for pushing this forward! ❤️ 

> EDIT: Yup, it just works, no patching seems to be needed. Or are we expecting a runtime error?

@SomeoneSerge  I'm afraid the patch is needed for Darwin: https://hydra.nixos.org/build/248915128/nixlog/1
