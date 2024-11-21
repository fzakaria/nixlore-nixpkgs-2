From: "nakibrayane" <nakibrayane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing service doesn't delete folders when `overrideFolders = true`, and folder IDs contain a `/`.
Date: Thu, 21 Nov 2024 17:43:33 +0000
Message-ID: <259748.c2491881971@nixpkgs.nixlore.dev>
In-Reply-To: <259748@nixpkgs.nixlore.dev>
References: <259748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259748#issuecomment-2491881971
X-GitHub-Login: nakibrayane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can repreduce this using syncthing nixosModule.
