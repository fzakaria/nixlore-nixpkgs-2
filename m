From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Mon, 06 Feb 2023 23:04:47 +0000
Message-ID: <214840.c1419907700@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1419907700
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the stutter, `pkgs.nextcloud.nextcloud26`, certainly irks me, but I am not fundamentally opposed; would you want to setup all the new symbols, or just slowly create new ones and remove deprecated ones?

EDIT: should `pkgs.nextcloud` track the stable/latest release, or just be an attrset?
