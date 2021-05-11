From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 0.11.13 -> 0.12.3
Date: Tue, 11 May 2021 18:24:15 +0000
Message-ID: <122594.c838953174@nixpkgs.nixlore.dev>
In-Reply-To: <122594@nixpkgs.nixlore.dev>
References: <122594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122594#issuecomment-838953174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worst case they run a hook which was not disabled and everyone thought it was run. So far I don't know any regressions from it and consider it very safe to add them.
