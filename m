From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 20:56:16 +0000
Message-ID: <209638.c1377841289@nixpkgs.nixlore.dev>
In-Reply-To: <209638@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#issuecomment-1377841289
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the review! I have yet to set up Nix/NixOS on my main machine, and running `nix-shell -p nixpkgs-review --run 'nixpkgs-review rev HEAD'` completely froze up my older laptop so I didn't manage to run the review command, sorry about that.

No worries! Sounds like your older laptop doesn't have enough RAM for the expensive eval it does to compare which packages have changed (which I mean, my laptop until a few weeks ago would require me to close all web browsers and apps and even then still had to use some swap for the nixpkgs-review evals to complete)
