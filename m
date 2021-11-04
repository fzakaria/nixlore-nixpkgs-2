From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174, enable `buildGo117Module`
Date: Thu, 04 Nov 2021 11:27:41 +0000
Message-ID: <144588.c960675554@nixpkgs.nixlore.dev>
In-Reply-To: <144588@nixpkgs.nixlore.dev>
References: <144588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144588#issuecomment-960675554
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway it's past my bedtime. Please someone tell me if I'm hallucinating here.

No idea, I just re-read the original discussion and Go's 1.17 changelog also states that a somewhat newer SDK is newer, however I have almost no idea about x86_64-darwin internals, so I'm perhaps missing some context :) 

Anyway, if Go 1.17 works fine for everyone and the Go codeowner agree, I don't have a problem with unmarking x86_64-darwin as broken, of course :)
