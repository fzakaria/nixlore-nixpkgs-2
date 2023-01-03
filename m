From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonic-pi: add updateScript and add ruby to nativeBuildInputs
Date: Tue, 03 Jan 2023 13:16:04 +0000
Message-ID: <201755.c1369755860@nixpkgs.nixlore.dev>
In-Reply-To: <201755@nixpkgs.nixlore.dev>
References: <201755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201755#issuecomment-1369755860
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `updateScript` is mostly stolen from other packages I have in nixpkgs, so hopefully there's no major concern there given most of the code is already elsewhere (I may refactor it out one day to make the bash functions available under better names for any `updateScript`, though, but for now it's just copied as needed)
