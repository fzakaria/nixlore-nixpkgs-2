From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Fri, 23 Apr 2021 04:05:39 +0000
Message-ID: <101229.c825370368@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-825370368
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would do it but stdenv does currently not build in Darwin which is already a bad starting point.

@SuperSandro2000 Does https://github.com/NixOS/nixpkgs/pull/107013 address that or are stdenv and bootstrap stdenv two different things, and fixing bootstrap stdenv isn't enough to fix stdenv?
