From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Thu, 18 May 2023 19:04:49 +0000
Message-ID: <230888.c1553507809@nixpkgs.nixlore.dev>
In-Reply-To: <230888@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#issuecomment-1553507809
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frederictobiasc I think you want to enable `createLocally` for your deployment, this is what was introduced for a while and reverted because of the current release restrictions.
