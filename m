From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] gitlab: 13.0.14 -> 13.6.0
Date: Mon, 23 Nov 2020 16:53:57 +0000
Message-ID: <104587.c732287916@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587#issuecomment-732287916
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually work?
I'm seeing this in my logs and git things don't actually seem to work: 
```
gitaly[2024]: time="2020-11-23T17:50:05+01:00" level=fatal msg="unsupported Git version: \"2.28.0\""
```
