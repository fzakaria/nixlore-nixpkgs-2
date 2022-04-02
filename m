From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] steam-fhs: remove unecessary symlink
Date: Sat, 02 Apr 2022 19:14:48 +0000
Message-ID: <166773.c1086705331@nixpkgs.nixlore.dev>
In-Reply-To: <166773@nixpkgs.nixlore.dev>
References: <166773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166773#issuecomment-1086705331
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure, it might still be used by someone downstream to tweak the FHS / Runtime Env

It does not evaluate as-is (see failing ofborg-eval job).
