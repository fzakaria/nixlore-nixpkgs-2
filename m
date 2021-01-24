From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: Add a "USE flag" for Wayland support
Date: Sun, 24 Jan 2021 13:59:14 +0000
Message-ID: <110693.c766352511@nixpkgs.nixlore.dev>
In-Reply-To: <110693@nixpkgs.nixlore.dev>
References: <110693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110693#issuecomment-766352511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to disable this on darwin or the stdenv breaks.
