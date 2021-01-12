From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure-agent: fix deprecation warning
Date: Tue, 12 Jan 2021 14:08:03 +0000
Message-ID: <109099.c758677607@nixpkgs.nixlore.dev>
In-Reply-To: <109099@nixpkgs.nixlore.dev>
References: <109099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109099#issuecomment-758677607
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I only have limited understanding of how the azure-agent actually works. I just know it's a complicated python application. I would consider the update to be necessary, but I don't enough time to dig into it. So, I did the next best thing: make sure it won't break with the next major release of nixos.
