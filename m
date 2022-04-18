From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xivlauncher: init at 1.0.0.4
Date: Mon, 18 Apr 2022 23:10:56 +0000
Message-ID: <169121.c1101842402@nixpkgs.nixlore.dev>
In-Reply-To: <169121@nixpkgs.nixlore.dev>
References: <169121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169121#issuecomment-1101842402
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, i hadn't actually tested the binary that time. it should be good now... though i'm annoyed that i have to specify `--no-self-contained` for the build stage here, while it seems to break other dotnet builds
