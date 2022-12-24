From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvorak keymap test fails
Date: Sat, 24 Dec 2022 13:09:50 +0000
Message-ID: <207181.c1364528249@nixpkgs.nixlore.dev>
In-Reply-To: <207181@nixpkgs.nixlore.dev>
References: <207181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207181#issuecomment-1364528249
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a fix that runs the test dozens of times without issue on a machine that otherwise reproduces the issue fairly reliably.
 - #207563
