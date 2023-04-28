From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Fri, 28 Apr 2023 22:36:32 +0000
Message-ID: <228586.c1528163161@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1528163161
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with mesa >= 23.0 such mismatches are greater risk than before. I've been repeating this advice quite a lot.

@vcunat It feels like there should be a way of mitigating this type of issue to prevent it from happening again in the future. I thought Nix was designed to avoid such dependency issues 🙁
