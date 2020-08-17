From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to build Iosevka Sparkle results in monospace (should be proportional)
Date: Mon, 17 Aug 2020 16:53:44 +0000
Message-ID: <95610.c674993598@nixpkgs.nixlore.dev>
In-Reply-To: <95610@nixpkgs.nixlore.dev>
References: <95610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95610#issuecomment-674993598
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration has `design = [ "type" ... ]`, so it should produce a monospaced font. I don't understand what the bug is supposed to be here.
