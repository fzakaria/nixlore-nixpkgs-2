From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] plasma5: 5.20 -> 5.21
Date: Thu, 25 Feb 2021 17:21:07 +0000
Message-ID: <110536.c786066687@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536#issuecomment-786066687
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything additional required here that I am missing?

This means that there is a package outside Plasma, that depends on Plasma, that was horribly broken before this pull request.
