From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk21, openjfx21: init at 21
Date: Sun, 08 Oct 2023 22:23:01 +0000
Message-ID: <258507.c1752177402@nixpkgs.nixlore.dev>
In-Reply-To: <258507@nixpkgs.nixlore.dev>
References: <258507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258507#issuecomment-1752177402
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR broke nixpkgs-review on Darwin because it tries and fails to import `darwin/meta.nix`.

I've just merged #259825, whose last commit should have solved this. Would you please test again?
