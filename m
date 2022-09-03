From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ansible-later: 2.0.16 -> 2.0.19
Date: Sat, 03 Sep 2022 11:17:23 +0000
Message-ID: <189581.c1236098786@nixpkgs.nixlore.dev>
In-Reply-To: <189581@nixpkgs.nixlore.dev>
References: <189581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189581#issuecomment-1236098786
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't consider that this will trigger a lot of rebuilds because of `jsonschema`. Maybe it would be better to go with #189477 if it works with the current version.
