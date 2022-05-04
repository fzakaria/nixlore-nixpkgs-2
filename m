From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix sile for darwin platforms now that there is a makeBinaryWrapper solution
Date: Wed, 04 May 2022 12:33:45 +0000
Message-ID: <171473.c1117259729@nixpkgs.nixlore.dev>
In-Reply-To: <171473@nixpkgs.nixlore.dev>
References: <171473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171473#issuecomment-1117259729
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it easy to toggle between the plaintext and binary versions ? 
I think the lua wrapping system is currently broken (at least some stuff is suboptimal) and I rely on the plaintext wrappers a lot to fix the issues.

I am ok with the idea but I need to learn about implications/how it affects the code. A PR would be nice
