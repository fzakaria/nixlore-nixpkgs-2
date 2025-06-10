From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Tue, 10 Jun 2025 21:34:49 +0000
Message-ID: <259641.c2960637884@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2960637884
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I shutdown my computer, recently, I have to wait 1min 30 sec that a job end.

Probably this issue https://github.com/pop-os/cosmic-settings/issues/1154

Enabling geoclue2 should fix it https://github.com/NixOS/nixpkgs/pull/412260/files
