From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 17:08:21 +0000
Message-ID: <258392.r1868356830@nixpkgs.nixlore.dev>
In-Reply-To: <258392@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#pullrequestreview-1868356830
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build this with the `FIND_PACKAGE_ARGS` patch (and without patching eigen at all), so far at 94% without errors. Waiting

EDIT: Yup, it just works, no patching seems to be needed. Or are we expecting a runtime error?

Uhm, I don't know which `ref` should I push to to update the PR?
