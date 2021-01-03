From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Pyro4: Fix hanging tests on darwin
Date: Sun, 03 Jan 2021 00:52:49 +0000
Message-ID: <108269.c753550402@nixpkgs.nixlore.dev>
In-Reply-To: <108269@nixpkgs.nixlore.dev>
References: <108269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108269#issuecomment-753550402
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `__darwinAllowLocalNetworking = true;` trick worked on my machine
