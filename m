From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: let hashedPassword take precedence over initialHashedPassword
Date: Thu, 23 Feb 2023 15:34:15 +0000
Message-ID: <209606.c1441988240@nixpkgs.nixlore.dev>
In-Reply-To: <209606@nixpkgs.nixlore.dev>
References: <209606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209606#issuecomment-1441988240
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated the `initialPassword` documentation too while I was at it, since it looks like `password` does take precedence over `initialPassword` already but doesn't give a clear precedence order in the description
