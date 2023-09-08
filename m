From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frida.frida-gum: init at 16.1.8
Date: Fri, 08 Sep 2023 14:44:48 +0000
Message-ID: <254047.c1711788272@nixpkgs.nixlore.dev>
In-Reply-To: <254047@nixpkgs.nixlore.dev>
References: <254047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254047#issuecomment-1711788272
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~todo: do this awful nonsense to generate the final headers, since there is header-merging in the pipeline but not integrated with the meson build process (UGHhhhhh): https://github.com/frida/frida/blob/main/releng/devkit.py#L124~~

~~and the output files are suffixed. I think I am going to put this one on ice until further motivated, because holy cow.~~
