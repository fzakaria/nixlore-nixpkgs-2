From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @electron-forge/cli: init at 6.0.0-beta.54
Date: Sat, 06 Mar 2021 09:41:05 +0000
Message-ID: <115230.c791903548@nixpkgs.nixlore.dev>
In-Reply-To: <115230@nixpkgs.nixlore.dev>
References: <115230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115230#issuecomment-791903548
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested to be functional. Didn't test any other package changed by this commit. Currently there's also https://github.com/NixOS/nixpkgs/pull/114574 which changes files in `node-packages.nix` and it has merge conflicts already. @CMCDragonkai would you like to get past the read only permissions issue before merging?
