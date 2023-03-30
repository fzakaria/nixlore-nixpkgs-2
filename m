From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-notify_push: 0.6.0 -> 0.6.1
Date: Thu, 30 Mar 2023 14:23:44 +0000
Message-ID: <223582.c1490399363@nixpkgs.nixlore.dev>
In-Reply-To: <223582@nixpkgs.nixlore.dev>
References: <223582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223582#issuecomment-1490399363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add an assertion that `nextcloud-notify_push` and `nextcloudPackages.apps.notify_push` are on the same version?

That would only be relevant if the apps from nixpkgs are used, which I don't. Not sure if and how that is enforced by the app or if it even matters.
