From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some node packages broken with `npm ERR! Maximum call stack size exceeded`
Date: Fri, 30 Oct 2020 15:08:13 +0000
Message-ID: <100077.c719608850@nixpkgs.nixlore.dev>
In-Reply-To: <100077@nixpkgs.nixlore.dev>
References: <100077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100077#issuecomment-719608850
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Just noting that vscode+rust debugging on nixos seems to be pretty difficult until #101179  is merged? My current workaround is to add oxalica's fork as a channel and pull the package from there. Just wanted to throw my +1 in for getting that merged, and see if maybe there was another workaround in the meantime?
