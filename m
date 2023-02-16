From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: init at 2.5.3
Date: Thu, 16 Feb 2023 15:25:01 +0000
Message-ID: <216604.c1433261310@nixpkgs.nixlore.dev>
In-Reply-To: <216604@nixpkgs.nixlore.dev>
References: <216604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216604#issuecomment-1433261310
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `ghostscript_headless` is better. `ccalpdf` works for me now, and the closure size isn't bad.

I don't see the use of `dirname` you're talking about, though. Am I blind?
