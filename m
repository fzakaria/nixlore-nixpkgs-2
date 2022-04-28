From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot fails when importing a ZFS pool of LVM volumes with `Failed to find executable lvm: No such file or directory`
Date: Thu, 28 Apr 2022 07:20:23 +0000
Message-ID: <165032.c1111837513@nixpkgs.nixlore.dev>
In-Reply-To: <165032@nixpkgs.nixlore.dev>
References: <165032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165032#issuecomment-1111837513
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to not be happening anymore, maybe this fixed the issue:
https://github.com/NixOS/nixpkgs/pull/168302/files#diff-3c570009a2c7ab89324c8b85e157992451fecd47f332e51c4dc8d4351b7c1540R44
Can anyone confirm this would be a possible fix?
