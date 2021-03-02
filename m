From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Tue, 02 Mar 2021 14:38:49 +0000
Message-ID: <114710.c788955094@nixpkgs.nixlore.dev>
In-Reply-To: <114710@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#issuecomment-788955094
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to go into PRINT_MODE:TEXT to avoid an SDL initialization failure. I'm running on wayland/sway if that matters.

Latest commit in this PR segfaults for me as well.
