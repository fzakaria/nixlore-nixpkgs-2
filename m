From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Sat, 26 Jun 2021 19:48:20 +0000
Message-ID: <128154.c869053081@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-869053081
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as they keep using bower, it will be difficult for us to keep that package up to date. The last time I touched this package I had to fight with it a lot.

I don't understand why they keep using that tool. If I remember correctly, it's EOL and has known vulnerabilities. This is kinda worrisome since Cryptpad is a security tool.
