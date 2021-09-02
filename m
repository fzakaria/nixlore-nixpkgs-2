From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.6.1 -> 1.7.0
Date: Thu, 02 Sep 2021 21:23:32 +0000
Message-ID: <136505.c912067952@nixpkgs.nixlore.dev>
In-Reply-To: <136505@nixpkgs.nixlore.dev>
References: <136505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136505#issuecomment-912067952
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was fetchSubmodules required there? interesting...

Yes, because rofi has 2 submodules in https://github.com/davatorium/rofi/tree/next/subprojects, required for the build
