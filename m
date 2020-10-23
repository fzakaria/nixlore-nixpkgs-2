From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix build on darwin
Date: Fri, 23 Oct 2020 13:38:18 +0000
Message-ID: <101441.c715346619@nixpkgs.nixlore.dev>
In-Reply-To: <101441@nixpkgs.nixlore.dev>
References: <101441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101441#issuecomment-715346619
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that is weird, I can build it on darwin:
```sh
$ nix-build -A ruby
/nix/store/rvb7avdslzv8rc60cgj13pzkqyr0a8bx-ruby-2.6.6
```
did you use nixpkgs-review? could you please create a pastebin with the output?
