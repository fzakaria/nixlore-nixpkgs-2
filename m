From: "M3chanism" <M3chanism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation for common lisp
Date: Sat, 29 Apr 2023 15:37:07 +0000
Message-ID: <201882.c1528814486@nixpkgs.nixlore.dev>
In-Reply-To: <201882@nixpkgs.nixlore.dev>
References: <201882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201882#issuecomment-1528814486
X-GitHub-Login: M3chanism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a handful of hackey solutions for getting quicklisp running with sbcl but there always seems to be some compromise. Would making a derivation that runs sbcl in an FHS environment solve the issue?
