From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.13.0 -> 0.14.0
Date: Thu, 24 Jun 2021 19:24:06 +0000
Message-ID: <127897.c867894256@nixpkgs.nixlore.dev>
In-Reply-To: <127897@nixpkgs.nixlore.dev>
References: <127897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127897#issuecomment-867894256
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've extracted the Sway update into a dedicated PR as that caused issues with the test (WIP): #128036 

The rest should be good to go now.
I'll run a few manual tests and merge it then.

@ofborg test cage cagebreak sway
2
