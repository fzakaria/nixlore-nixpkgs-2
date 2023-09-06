From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JUCE
Date: Wed, 06 Sep 2023 01:22:13 +0000
Message-ID: <252737.c1707511809@nixpkgs.nixlore.dev>
In-Reply-To: <252737@nixpkgs.nixlore.dev>
References: <252737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252737#issuecomment-1707511809
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @multivac61.

I've created a derivation that works but just wanted to check with you that it's outputting the correct binaries first.

My derivation outputs:
- juce_lv2_helper
- juce_vst3_helper
- juceaide

Is this correct? 

I'd tried using the releases upstream provides and noticed that they provide both a DemoRunner and a Projucer executable instead.
