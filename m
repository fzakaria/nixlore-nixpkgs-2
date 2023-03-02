From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Thu, 02 Mar 2023 08:28:03 +0000
Message-ID: <217229.c1451479971@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#issuecomment-1451479971
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rewritten the package to take advantage of fixed-output derivations. I've also added a function to build Zigmod packages and a test for it.
