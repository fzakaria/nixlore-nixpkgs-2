From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Sun, 01 Nov 2020 20:40:27 +0000
Message-ID: <101976.c720148226@nixpkgs.nixlore.dev>
In-Reply-To: <101976@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#issuecomment-720148226
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been unable to reproduce the issue on two different machines, but I assume it has something to do with bash and a missing symlink to it on `/bin/sh`. If it still doesn't work, do you have any pointers on how I can reproduce the issue?
