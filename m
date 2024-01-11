From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Thu, 11 Jan 2024 09:25:33 +0000
Message-ID: <230775.c1886703102@nixpkgs.nixlore.dev>
In-Reply-To: <230775@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#issuecomment-1886703102
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could ask the plugin developers to provide a way to build it in CPU-only mode, which would not require tensorrt_provider_factory.h to build, if that is not already an option.
