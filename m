From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Sun, 26 Feb 2023 15:18:52 +0000
Message-ID: <217852.c1445387063@nixpkgs.nixlore.dev>
In-Reply-To: <217852@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#issuecomment-1445387063
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see the updated PR.

* Added `teleport_11` alongside the updated default `teleport` (12)
* Added `package` option to the module
* Updated release notes to recommend setting this option to upgrade to v11.
