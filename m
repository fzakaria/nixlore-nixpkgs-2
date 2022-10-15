From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: init at 4.5.2
Date: Sat, 15 Oct 2022 09:55:32 +0000
Message-ID: <195991.c1279709324@nixpkgs.nixlore.dev>
In-Reply-To: <195991@nixpkgs.nixlore.dev>
References: <195991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195991#issuecomment-1279709324
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't remember if this is a nitpick or required, but `pname` should match the all-packages entry. 

Just re-read the [naming guideline](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming) and apparently we ought to switch to a lowercase name or a dashed one, which makes the recent camel-case switch redundant..

Lowercase looks way too cramped when compared to dashed naming and therefore I'll use that instead.
