From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug in latest Intel microcode update results in failure to boot and heavy screen glitching on Dell XPS 13 9310
Date: Thu, 19 Nov 2020 19:15:35 +0000
Message-ID: <104301.c730581619@nixpkgs.nixlore.dev>
In-Reply-To: <104301@nixpkgs.nixlore.dev>
References: <104301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104301#issuecomment-730581619
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This microcode update has been removed until the issue has been resolved.

It looks like this is the commit the administrator is referring to that removes the update here https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/commit/49bb67f32a2e3e631ba1a9a73da1c52e1cac7fd9.
