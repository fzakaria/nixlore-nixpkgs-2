From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to test wayland programs
Date: Sun, 11 Apr 2021 21:30:39 +0000
Message-ID: <119016.c817375758@nixpkgs.nixlore.dev>
In-Reply-To: <119016@nixpkgs.nixlore.dev>
References: <119016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119016#issuecomment-817375758
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think pytesseract is being used for the OCR, which uses Google's tesseract engine. AFAIK it should produce reproducible result given the same image.
