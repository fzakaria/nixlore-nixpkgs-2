From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] home-assistant: 2023.3.6 -> 2023.4.0
Date: Thu, 06 Apr 2023 11:43:15 +0000
Message-ID: <224882.c1498932823@nixpkgs.nixlore.dev>
In-Reply-To: <224882@nixpkgs.nixlore.dev>
References: <224882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224882#issuecomment-1498932823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kulersky, snooz and zerproc fail because they're incompatible with bleak>=0.20 and home-assistant requires 0.20.1.
