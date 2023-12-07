From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SimpleDRM in the kernel config
Date: Thu, 07 Dec 2023 17:05:35 +0000
Message-ID: <155533.c1845728815@nixpkgs.nixlore.dev>
In-Reply-To: <155533@nixpkgs.nixlore.dev>
References: <155533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155533#issuecomment-1845728815
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please enable simpledrm for x86_64 only at least, you're making unable for people to use wayland graphics with vesa and the most widely used processor family in favor of people with some obscure processors.
