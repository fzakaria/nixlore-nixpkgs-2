From: "tlebon" <tlebon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Mon, 12 Dec 2022 20:30:16 +0000
Message-ID: <205707.c1347261528@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1347261528
X-GitHub-Login: tlebon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

theres multiple dev tools levels in the wire app. can you try 
`Wire --devtools=1 --enable-logging`
this should get more substantive logs
