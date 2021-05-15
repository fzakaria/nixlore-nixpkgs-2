From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swappy is broken
Date: Sat, 15 May 2021 22:48:11 +0000
Message-ID: <123153.c841735690@nixpkgs.nixlore.dev>
In-Reply-To: <123153@nixpkgs.nixlore.dev>
References: <123153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123153#issuecomment-841735690
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to give it a image with `-f file.png `or `grim -g "$(slurp)" - | swappy -f -`. so working as intended

https://github.com/jtheoof/swappy#example-usage
