From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cln: fix build on darwin
Date: Fri, 27 May 2022 19:50:06 +0000
Message-ID: <172921.c1139981455@nixpkgs.nixlore.dev>
In-Reply-To: <172921@nixpkgs.nixlore.dev>
References: <172921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172921#issuecomment-1139981455
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken `ginac` on darwin-x86_64: https://hydra.nixos.org/build/177064196
