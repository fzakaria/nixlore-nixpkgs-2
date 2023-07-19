From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Wed, 19 Jul 2023 20:45:30 +0000
Message-ID: <215829.c1642731734@nixpkgs.nixlore.dev>
In-Reply-To: <215829@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#issuecomment-1642731734
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master. The module now avoids using `leaveDotGit = true` by manually specifying the commit hash.
