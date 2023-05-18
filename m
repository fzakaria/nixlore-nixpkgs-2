From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_14: is EOL on 2023-04-30, nodejs_16: goes EOL during 23.05 release
Date: Thu, 18 May 2023 12:27:57 +0000
Message-ID: <229910.c1552980047@nixpkgs.nixlore.dev>
In-Reply-To: <229910@nixpkgs.nixlore.dev>
References: <229910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229910#issuecomment-1552980047
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't support nodejs_16 through NixOS 23.05, so it has to be marked EOL as well, as we cannot really cut support mid-release.
