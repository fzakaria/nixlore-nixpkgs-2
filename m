From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Wed, 09 Nov 2022 08:27:58 +0000
Message-ID: <198113.c1308386118@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1308386118
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's also important to resolve this before 22.11, self-assigning.

Could you please test the whole "local migration to another KEK" thingie I've [outlined earlier](https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1303872374)? If that's not possible, I doubt there's anything we can actually do with this PR.
