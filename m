From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1 - enable build with examples
Date: Mon, 26 Dec 2022 16:03:00 +0000
Message-ID: <207513.c1365262448@nixpkgs.nixlore.dev>
In-Reply-To: <207513@nixpkgs.nixlore.dev>
References: <207513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207513#issuecomment-1365262448
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak by triggering rebuilds you mean it will rebuild everything that depends on libusb1? 

If that the case, is there a way to put the lib.option withExamples outside the event handlers? sorry i'm new to nix and its syntax
