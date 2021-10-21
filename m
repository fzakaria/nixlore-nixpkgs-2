From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: explicitly disable parallel building
Date: Thu, 21 Oct 2021 08:33:46 +0000
Message-ID: <142385.c948383813@nixpkgs.nixlore.dev>
In-Reply-To: <142385@nixpkgs.nixlore.dev>
References: <142385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142385#issuecomment-948383813
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to apply it easily as it relies on prior changes in the tree:

```
       > applying patch /nix/store/l9fic7b4ri966hmay3c4pdsnw7ipy3s7-28d2781d9216115543aa3f0a0ffb7b4ee0fac551.patch
       > patching file configure.in
       > Hunk #1 FAILED at 377.
```
