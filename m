From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 94.0 -> 94.0.1
Date: Sun, 21 Nov 2021 23:18:18 +0000
Message-ID: <145005.c974916806@nixpkgs.nixlore.dev>
In-Reply-To: <145005@nixpkgs.nixlore.dev>
References: <145005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145005#issuecomment-974916806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox releases currently cannot be backported automatically, because of conflicts in the wrapper that have not been backported. This will hopefully improve with the 21.11 release.
