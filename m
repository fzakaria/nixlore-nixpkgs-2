From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensearch-cli cannot find java "in bundled sdk"
Date: Sun, 11 Jun 2023 21:23:55 +0000
Message-ID: <237057.c1586343029@nixpkgs.nixlore.dev>
In-Reply-To: <237057@nixpkgs.nixlore.dev>
References: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057#issuecomment-1586343029
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/6224096/71901277-439c-4d93-aebd-ee3317c89674)

seems like bundled by mistake. I will make a PR to delete that file. Maybe we should package then opensearch-cli as separate package :)
