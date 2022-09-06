From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: 1.18 -> 1.19 +
Date: Tue, 06 Sep 2022 09:18:21 +0000
Message-ID: <166727.c1237886650@nixpkgs.nixlore.dev>
In-Reply-To: <166727@nixpkgs.nixlore.dev>
References: <166727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166727#issuecomment-1237886650
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I ever figured out how to actually verify that it works at run time, but IIRC the change here made CMake pick up the fact that pyside is available.
