From: "howdoicomputer" <howdoicomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Thu, 29 Apr 2021 00:14:58 +0000
Message-ID: <93327.c828860217@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-828860217
X-GitHub-Login: howdoicomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm new to NixOS and am trying to build a vmware appliance that contains a working development environment. This is my first exposure to Nix and is a side project that is intended to help me learn as well as potentially solve a real business need at work. I've read through this thread and through the other thread (well, not a full read because I don't have hours) and I'm still confused.

If I want to install Terraform 0.11.14 and Terraform 0.14.X and then switch between them... how do I do that? Do I continue to use tooling like `asdf`? Do I curl binaries and put them in my $PATH like the caveman days? The Terraform package in the NixOS packages doesn't even have a 0.14. Do I write my own modules? Does NixOS not fit my use case? 

I'm not an intelligent man. What is the simplest answer to this question for Nix/NixOS?
