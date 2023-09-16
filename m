From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phan: 5.4.1 -> 5.4.2
Date: Sat, 16 Sep 2023 15:29:32 +0000
Message-ID: <255486.c1722253881@nixpkgs.nixlore.dev>
In-Reply-To: <255486@nixpkgs.nixlore.dev>
References: <255486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255486#issuecomment-1722253881
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want, you can use the new PHP/Composer builder and the new directory structure (_even if it will be done automatically at some point_).

Here's some examples on how to use the new PHP/Composer builder: 

- https://github.com/NixOS/nixpkgs/pull/255176
- https://github.com/NixOS/nixpkgs/pull/255122

Use the new directory structure (https://youtu.be/vEpjHNZYwkA?si=NNAZTlG-nnGxemS5) in your PR, just like in:

- https://github.com/NixOS/nixpkgs/pull/255249
- https://github.com/NixOS/nixpkgs/pull/255255
