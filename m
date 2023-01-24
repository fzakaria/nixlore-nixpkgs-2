From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend does not work
Date: Tue, 24 Jan 2023 12:24:22 +0000
Message-ID: <212415.c1401852709@nixpkgs.nixlore.dev>
In-Reply-To: <212415@nixpkgs.nixlore.dev>
References: <212415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212415#issuecomment-1401852709
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once again, this isn't a Pipewire bug, it's a kernel bug, and only people with specific hardware are affected by it. It's very likely the kernel or the firmware will be fixed to handle this correctly eventually, so I'd rather not diverge from upstream Pipewire for a workaround.
