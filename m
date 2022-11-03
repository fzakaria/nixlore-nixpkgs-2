From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.user.<unit-type>.<name>.wantedBy` suggests to use `multi-user.target`
Date: Thu, 03 Nov 2022 07:24:57 +0000
Message-ID: <143811.c1301728750@nixpkgs.nixlore.dev>
In-Reply-To: <143811@nixpkgs.nixlore.dev>
References: <143811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143811#issuecomment-1301728750
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thats indeed a good start, though I'd love if the docs wouldn't be shared between user and system services and the option would only discuss the relevant target.

I see though how thats not that easy under the current architecture.
