From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] leptonica: 1.82.0 -> 1.83.0
Date: Thu, 12 Jan 2023 23:02:06 +0000
Message-ID: <210409.c1381087803@nixpkgs.nixlore.dev>
In-Reply-To: <210409@nixpkgs.nixlore.dev>
References: <210409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210409#issuecomment-1381087803
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings tesseract <=4 much unhappiness on multiple platforms.

@ofborg build tesseract tesseract4  jbig2enc
