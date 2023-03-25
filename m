From: "benwis" <benwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Sat, 25 Mar 2023 21:19:35 +0000
Message-ID: <215400.c1483924788@nixpkgs.nixlore.dev>
In-Reply-To: <215400@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#issuecomment-1483924788
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started working on this PR myself without first checking is someone has made one already. I left some `darwin` related comments as it's the platform I use myself.

Definitely done that before, I have no way to test these, but I'm happy to make the changes. I think I only need them on build, which would be nativeBuildInputs. I'll make the changes shortly
