From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenStdenv: create writable cache directory
Date: Sun, 10 Jul 2022 11:59:17 +0000
Message-ID: <172207.c1179714538@nixpkgs.nixlore.dev>
In-Reply-To: <172207@nixpkgs.nixlore.dev>
References: <172207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172207#issuecomment-1179714538
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I wonder if it is possible to document this in `doc/languages-frameworks/emscripten.section.md`, so we will know what to do when we override the configure phase, e.g. for building cmake based projects.
