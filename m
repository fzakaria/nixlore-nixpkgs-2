From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser: Renderer process crashed
Date: Sat, 01 Aug 2020 07:04:40 +0000
Message-ID: <94312.c667485494@nixpkgs.nixlore.dev>
In-Reply-To: <94312@nixpkgs.nixlore.dev>
References: <94312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94312#issuecomment-667485494
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been getting these rendere crashes too. I thought about applying the patch from the related QT bug you mentioned, but Qt 5.14.2 was just merged into Nixpkgs staging, which should fix the issue. If I go the patch route, I'd have to compile Chromium which is no small feat for my computer ;)
