From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Tue, 27 Sep 2022 07:46:48 +0000
Message-ID: <188322.c1259117002@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1259117002
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone on an `aarch64-darwin` system can confirm it works I'll merge this PR.

I'm unable to disable SIP on my M1 Air currently so I can't test the scripting add-on (something to do with my NixOS/Asahi install), but this derivation builds without any issues and yabai works fine.
