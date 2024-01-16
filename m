From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Tue, 16 Jan 2024 15:52:08 +0000
Message-ID: <230775.c1894023031@nixpkgs.nixlore.dev>
In-Reply-To: <230775@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#issuecomment-1894023031
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now builds correctly without GPU support on nix stable.
On master, we have an issue to build onnx which blocks us https://github.com/NixOS/nixpkgs/pull/281011
