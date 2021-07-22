From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 15:32:42 +0000
Message-ID: <131024.c885008518@nixpkgs.nixlore.dev>
In-Reply-To: <131024@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#issuecomment-885008518
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lastly, could you fix the commit order & contents?
> 
> * the dependency `libcsys` should be committed before the application `coreaction` that uses it, and
> * the `libcsys` commit shouldn't contain the patch addition to `coreaction`, that belongs in the `coreaction` commit.
> 
> LGTM otherwise, x86_64 builds here and aarch64 builds on OfBorg.

Do not quite understand. Could you show on the example of my code.
