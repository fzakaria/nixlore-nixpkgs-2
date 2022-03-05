From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removeReferencesTo: correct region reference in fixupHook
Date: Sat, 05 Mar 2022 06:50:55 +0000
Message-ID: <162447.c1059708308@nixpkgs.nixlore.dev>
In-Reply-To: <162447@nixpkgs.nixlore.dev>
References: <162447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162447#issuecomment-1059708308
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should prolly target staging, considering the amount of rebuilds it causes.

Good point, updated. I wasn't expecting quite so many rebuilds since it didn't touch stdenv.
