From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Tue, 30 Jan 2024 11:30:09 +0000
Message-ID: <230775.c1916644044@nixpkgs.nixlore.dev>
In-Reply-To: <230775@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#issuecomment-1916644044
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onnx seems fine. onnxruntime fails to build though. should be fixed by https://github.com/NixOS/nixpkgs/pull/258392 according to https://github.com/NixOS/nixpkgs/pull/281011#issuecomment-1894183833
