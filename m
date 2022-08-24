From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{jitsi-meet,prosody}: Reload prosody after switch
Date: Wed, 24 Aug 2022 08:19:22 +0000
Message-ID: <167013.c1225360070@nixpkgs.nixlore.dev>
In-Reply-To: <167013@nixpkgs.nixlore.dev>
References: <167013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167013#issuecomment-1225360070
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.jitsi` passes. Considering the approvals and user testing, I'll merge this.

`nixosTests.prosody` is unaffected but fails.
EDIT: not on master. It works there.
