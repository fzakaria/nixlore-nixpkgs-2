From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: fix typo in services.buildbot-master.bpPort
Date: Fri, 05 Jun 2020 09:50:20 +0000
Message-ID: <89510.c639376750@nixpkgs.nixlore.dev>
In-Reply-To: <89510@nixpkgs.nixlore.dev>
References: <89510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89510#issuecomment-639376750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I edited the buildbot vm test to ensure setting both `pbPort` to int or str work and the test still succeeds.
