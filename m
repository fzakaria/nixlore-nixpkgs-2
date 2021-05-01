From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: fix build under go1.15
Date: Sat, 01 May 2021 10:42:43 +0000
Message-ID: <107940.c830610794@nixpkgs.nixlore.dev>
In-Reply-To: <107940@nixpkgs.nixlore.dev>
References: <107940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107940#issuecomment-830610794
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what we're missing here is a darwin tester who can check the build with and without this change on the same machine for us.
