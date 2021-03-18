From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Thu, 18 Mar 2021 20:07:38 +0000
Message-ID: <116644.c802252527@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#issuecomment-802252527
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks! Yeah, I did restart the nginx unit manually. But at least setting `extraGroups` for user `nginx` works..
