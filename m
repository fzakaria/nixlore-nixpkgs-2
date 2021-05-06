From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 08:31:48 +0000
Message-ID: <121895.r653100917@nixpkgs.nixlore.dev>
In-Reply-To: <121895@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#pullrequestreview-653100917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could use some systemd sandboxing. See https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Sandboxing and some other paragraphs.
