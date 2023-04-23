From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFirefox: add extraBuildCommands escape hatch
Date: Sun, 23 Apr 2023 11:52:18 +0000
Message-ID: <227779.c1519047210@nixpkgs.nixlore.dev>
In-Reply-To: <227779@nixpkgs.nixlore.dev>
References: <227779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227779#issuecomment-1519047210
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I realized I could just use `overrideAttrs`, so maybe this isn't worth the bother
