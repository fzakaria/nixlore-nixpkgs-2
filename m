From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synapse will not start if services.matrix-synapse.settings.trusted_key_servers does not specify verify_keys
Date: Sat, 12 Mar 2022 18:48:16 +0000
Message-ID: <163669.c1065940508@nixpkgs.nixlore.dev>
In-Reply-To: <163669@nixpkgs.nixlore.dev>
References: <163669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163669#issuecomment-1065940508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what you are saying is that we should make it default to an empty attrset instead of null?
