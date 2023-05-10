From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Wed, 10 May 2023 01:21:54 +0000
Message-ID: <230746.c1541136238@nixpkgs.nixlore.dev>
In-Reply-To: <230746@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#issuecomment-1541136238
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can repro the build failure on darwin. Maybe `TestDefaultExtensions/memory_ballast` doesn't work on darwin?
