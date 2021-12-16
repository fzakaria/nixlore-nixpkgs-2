From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No longer able to download Nvidia Video Codec SDK
Date: Thu, 16 Dec 2021 00:50:13 +0000
Message-ID: <150830.c995337077@nixpkgs.nixlore.dev>
In-Reply-To: <150830@nixpkgs.nixlore.dev>
References: <150830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150830#issuecomment-995337077
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expr has to be changed to use requireFile 
https://github.com/NixOS/nixpkgs/search?q=requirefile&type=
