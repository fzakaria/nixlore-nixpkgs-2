From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: remove wrapper
Date: Fri, 17 Feb 2023 09:50:05 +0000
Message-ID: <215588.c1434395184@nixpkgs.nixlore.dev>
In-Reply-To: <215588@nixpkgs.nixlore.dev>
References: <215588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215588#issuecomment-1434395184
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought I'd checked that but seems not, I'll look at adding a test for it so doesn't regress again.

Should be easy enough to fix but I don't want to break something else rushing though a fix so I'll revert it for now.

https://github.com/NixOS/nixpkgs/pull/216769
