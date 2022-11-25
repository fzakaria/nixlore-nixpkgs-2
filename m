From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkg-config` missing packages in search path
Date: Fri, 25 Nov 2022 10:01:04 +0000
Message-ID: <202802.c1327268302@nixpkgs.nixlore.dev>
In-Reply-To: <202802@nixpkgs.nixlore.dev>
References: <202802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202802#issuecomment-1327268302
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is intentional, i think you have to use `buildFHSUserEnv`
