From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Refactor to allow `etc` unit test
Date: Thu, 20 Jan 2022 19:45:55 +0000
Message-ID: <155892.c1017861390@nixpkgs.nixlore.dev>
In-Reply-To: <155892@nixpkgs.nixlore.dev>
References: <155892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155892#issuecomment-1017861390
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I understand correctly, this would allow us to build an `/etc/` for a machine on its own given a certain config, and then test that this meets certain criteria without spinning up a full VM?
