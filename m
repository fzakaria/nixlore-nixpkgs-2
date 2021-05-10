From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 11:33:00 +0000
Message-ID: <122439.r655530557@nixpkgs.nixlore.dev>
In-Reply-To: <122439@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#pullrequestreview-655530557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we use `listsAsDuplicateKeys = true`?
