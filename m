From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix 22.11 release notes
Date: Wed, 30 Nov 2022 20:17:09 +0000
Message-ID: <203665.c1332690370@nixpkgs.nixlore.dev>
In-Reply-To: <203665@nixpkgs.nixlore.dev>
References: <203665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203665#issuecomment-1332690370
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still required after the various cleanups done? (See [the current state](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2211.section.md) of the notes.)

Yes, it is. There's no text where option names should be, this is at best confusing and at worst, well, worst. Here's the screenshot to demonstrate what I mean:



![image](https://user-images.githubusercontent.com/66781795/204899330-83637bdc-5222-4f25-962b-763d3f18d435.png)
