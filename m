From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: 5.8.1 -> 5.9 && add artturin to maintainers
Date: Thu, 26 May 2022 13:17:00 +0000
Message-ID: <174721.c1138566566@nixpkgs.nixlore.dev>
In-Reply-To: <174721@nixpkgs.nixlore.dev>
References: <174721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174721#issuecomment-1138566566
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine here, but then in the $out/bin there's two zsh executables `zsh-5.9` and `zsh`, both are identical.
Do you think we could link one of them to the other?
