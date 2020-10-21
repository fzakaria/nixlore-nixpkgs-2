From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.1
Date: Wed, 21 Oct 2020 05:58:03 +0000
Message-ID: <101116.c713323704@nixpkgs.nixlore.dev>
In-Reply-To: <101116@nixpkgs.nixlore.dev>
References: <101116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101116#issuecomment-713323704
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the maintainer's suggestion, the current target is to-be-released-soon SageMath 9.2 instead of 9.1. SageMath 9.2 removes sagenb, a component causing many adhoc workarounds in the package, and supports Python 3 only.
