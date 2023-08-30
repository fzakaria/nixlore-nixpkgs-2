From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_resholve_API:_Can=E2=80=99t_write_keep_directive_with_absol?= =?utf-8?q?ute_Nix-store_path?=
Date: Wed, 30 Aug 2023 22:07:41 +0000
Message-ID: <252360.c1699912745@nixpkgs.nixlore.dev>
In-Reply-To: <252360@nixpkgs.nixlore.dev>
References: <252360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252360#issuecomment-1699912745
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That quote and the code examples made me assume that I was only allowed to put packages in the inputs list. If I had known that I could put paths to directories that contain executables, then I would have probably done that instead of trying to put an absolute store path into the script.

Thanks for this--my next question was going to be whether you had a sense of what the right breadcrumb would've been. (Left to my own devices, I would've gone off adding an admonition to the documentation for keep directives...)
