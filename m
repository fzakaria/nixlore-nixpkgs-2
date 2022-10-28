From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin: relax protobuf, tensorboard version constraints to fix build
Date: Fri, 28 Oct 2022 18:44:08 +0000
Message-ID: <198321.c1295336680@nixpkgs.nixlore.dev>
In-Reply-To: <198321@nixpkgs.nixlore.dev>
References: <198321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198321#issuecomment-1295336680
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note we have the pythonRelaxDepsHook for modifying wheel constraints.

I thought about that but wasn't sure whether it works with whl files as well. I'll give it a shot!
