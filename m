From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Thu, 05 Nov 2020 19:31:25 +0000
Message-ID: <102514.c722593373@nixpkgs.nixlore.dev>
In-Reply-To: <102514@nixpkgs.nixlore.dev>
References: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-722593373
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, let's have a separate PR for the module stuff. Since the pulse-bridge stuff is off by default this PR shouldn't change anything from the current state (where it doesn't exist to begin with).
