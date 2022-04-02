From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] steam-fhs: remove unecessary symlink
Date: Sat, 02 Apr 2022 16:53:11 +0000
Message-ID: <166773.r929586909@nixpkgs.nixlore.dev>
In-Reply-To: <166773@nixpkgs.nixlore.dev>
References: <166773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166773#pullrequestreview-929586909
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extraBuildCommands is referenced in line 266 (previously 272), so you should remove it there as well
