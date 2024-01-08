From: "vymiheev" <vymiheev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Mon, 08 Jan 2024 21:40:59 +0000
Message-ID: <175297.c1881865592@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1881865592
X-GitHub-Login: vymiheev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git submodule update --init --recursive
will solve problem
