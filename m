From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hedgedoc: Do not set StateDirectory to an absolute path
Date: Mon, 13 Jun 2022 16:22:52 +0000
Message-ID: <177536.c1154125896@nixpkgs.nixlore.dev>
In-Reply-To: <177536@nixpkgs.nixlore.dev>
References: <177536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177536#issuecomment-1154125896
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this removes uploadsPath, can we add uploadsPath to `ReadWritePaths` instead?
