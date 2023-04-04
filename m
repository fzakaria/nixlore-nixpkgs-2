From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 06:33:06 +0000
Message-ID: <221108.c1495423591@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495423591
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, but I don't follow. This PR simply removed a configuration option that repeated BIND's default value. In my understanding, this PR does not change anything. The setting of allow-setting was completely redundant.

What am I missing?
