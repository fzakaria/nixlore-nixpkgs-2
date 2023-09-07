From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-for-linux: 1.3.2 -> 1.3.8
Date: Thu, 07 Sep 2023 06:27:41 +0000
Message-ID: <251137.c1709549473@nixpkgs.nixlore.dev>
In-Reply-To: <251137@nixpkgs.nixlore.dev>
References: <251137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251137#issuecomment-1709549473
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I am also having trouble with the version of Teams currently on `nixos-unstable` (not this one). Changing electron to `electron_24` fixes the issues, as described in https://github.com/NixOS/nixpkgs/pull/249081.
