From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.29 -> 7.2.31, 7.3.16 -> 7.3.19, 7.4.6 -> 7.4.7
Date: Thu, 25 Jun 2020 16:02:37 +0000
Message-ID: <91495.c649652002@nixpkgs.nixlore.dev>
In-Reply-To: <91495@nixpkgs.nixlore.dev>
References: <91495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91495#issuecomment-649652002
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, so the aarch64-issue doesn't exist on 20.03 where we don't have the refactorings? Seems like a packaging bug to me then. Will take a look at this.

EDIT: my bad, only `php` is built there, sorry.
