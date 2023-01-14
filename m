From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-{desktop,server}: 0.57.5 -> 0.58.5
Date: Sat, 14 Jan 2023 11:25:55 +0000
Message-ID: <210420.c1382717666@nixpkgs.nixlore.dev>
In-Reply-To: <210420@nixpkgs.nixlore.dev>
References: <210420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210420#issuecomment-1382717666
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst , you're absolutely right. Apparently I only tested the `trilium-desktop`, thanks for looking into it.
I've changed the patch with the one you've provided and the server builds successfully. The server test also passes. The desktop application was unchanged.
