From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-pipe-viewer: 0.3.0 -> 0.4.7
Date: Sun, 14 May 2023 14:16:53 +0000
Message-ID: <231837.r1425558435@nixpkgs.nixlore.dev>
In-Reply-To: <231837@nixpkgs.nixlore.dev>
References: <231837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231837#pullrequestreview-1425558435
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Can't locate JSON.pm in @INC (you may need to install the JSON module) (@INC contains: /nix/store/h6w29i5ak6r703n3rf0m86460l4kimgf-perl5.36.0-pipe-viewer-0.4.6/lib/perl5/site_
perl/5.36.0//x86_64-linux-thread-multi /nix/store/h6w29i5ak6r703n3rf0m86460l4kimgf-perl5.36.0-pipe-viewer-0.4.6/lib/perl5/site_perl/5.36.0/ /nix/store/5qg40449fx96jl4sq0mbgifd
ppxq4zap-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/5qg40449fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/5qg4044
9fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/5.36.0/x86_64-linux-thread-multi /nix/store/5qg40449fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/5.36.0) at /nix/store/h6w29i
5ak6r703n3rf0m86460l4kimgf-perl5.36.0-pipe-viewer-0.4.6/lib/perl5/site_perl/5.36.0/WWW/PipeViewer/Worker.pm line 9.
BEGIN failed--compilation aborted at /nix/store/h6w29i5ak6r703n3rf0m86460l4kimgf-perl5.36.0-pipe-viewer-0.4.6/lib/perl5/site_perl/5.36.0/WWW/PipeViewer/Worker.pm line 9.
Compilation failed in require at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
[!] sending message failed: Broken pipe at /nix/store/h6w29i5ak6r703n3rf0m86460l4kimgf-perl5.36.0-pipe-viewer-0.4.6/bin/.gtk-pipe-viewer-wrapped line 1078.
[!] sending message failed: Broken pipe at /nix/store/h6w29i5ak6r703n3rf0m86460l4kimgf-perl5.36.0-pipe-viewer-0.4.6/bin/.gtk-pipe-viewer-wrapped line 1078.
```
