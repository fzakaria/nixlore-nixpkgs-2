From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: init at 5.0
Date: Sun, 09 Jul 2023 10:17:26 +0000
Message-ID: <240537.c1627670087@nixpkgs.nixlore.dev>
In-Reply-To: <240537@nixpkgs.nixlore.dev>
References: <240537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240537#issuecomment-1627670087
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a yabridge nor a bitwig-studio issue, I'm not having any issues with windows VSTs in bitwig.

Have you tried cleaning/updating the VSTs (something like `yabridgectl sync -pf` I think)?

For me all the VSTs are linked with glibc 2.37.
