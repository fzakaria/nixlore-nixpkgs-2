From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Sat, 29 Jun 2024 20:59:24 +0000
Message-ID: <137168.c2198333558@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-2198333558
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What specific issues do you forsee?

It should also be possible to have an option to turn this optimisation off and always import the full list of modules, regardless of enablement. 

I also found out that I wasn't the first person to think of this general idea: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-816881802
