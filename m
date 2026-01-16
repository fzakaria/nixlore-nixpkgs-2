From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 16 Jan 2026 11:51:47 +0000
Message-ID: <216245.c3759692348@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3759692348
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't make a good recommendation for the default here because I don't use face recognition and I don't know what users expect. But I'm happy to advise on any PAM changes in case you need to reorder the rule or anything.

We might need to in the future when linux-enable-ir-emitter ships v7.0.0. https://github.com/emixampp/linux-enable-ir-emitter?tab=readme-ov-file#integration-with-howdy
