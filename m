From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Bootstrap on RISC-V using gccgo
Date: Sat, 21 Jan 2023 04:38:42 +0000
Message-ID: <211717.c1399176588@nixpkgs.nixlore.dev>
In-Reply-To: <211717@nixpkgs.nixlore.dev>
References: <211717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211717#issuecomment-1399176588
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to work well with 1.18 and 1.19, but 1.20 fails 

Will probably work with newer gcc, I've got an open PR for gccgo12. https://github.com/NixOS/nixpkgs/pull/211850
