From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: properly set SystemCallFilter
Date: Sun, 23 Oct 2022 22:15:45 +0000
Message-ID: <197379.c1288213429@nixpkgs.nixlore.dev>
In-Reply-To: <197379@nixpkgs.nixlore.dev>
References: <197379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197379#issuecomment-1288213429
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the rationale for this?

I just noticed dnscrypt2-proxy is crashing on startup, on the latest nixos-unstable. Is this intended to fix that?
