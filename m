From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: module options to modify entry classes
Date: Thu, 31 Mar 2022 09:34:25 +0000
Message-ID: <161272.r927280179@nixpkgs.nixlore.dev>
In-Reply-To: <161272@nixpkgs.nixlore.dev>
References: <161272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161272#pullrequestreview-927280179
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Never merge `master` in your branch. Instead always rebase. This is to avoid unnecessary commits being merged in what is already a pretty big repository.

Also, fix the commits messages (below are just suggestions, you don't need to write exactly like this but you need to follow the template):
```
(nixos/grub): refactor adding class names => nixos/grub: added class names to entry options

Added configuration option for entry options => nixos/grub: added configuration option for entry options
```
