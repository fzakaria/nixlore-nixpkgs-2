From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: rewrite customizing-packages section
Date: Thu, 20 Oct 2022 17:58:32 +0000
Message-ID: <196955.c1285939301@nixpkgs.nixlore.dev>
In-Reply-To: <196955@nixpkgs.nixlore.dev>
References: <196955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196955#issuecomment-1285939301
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the CI is failing due to:

```
/nix/store/x8vlgycph5ii8nmslssqsbdgczqhvp4r-nixos-manual-combined/manual-combined.xml:2790: element link: validity error : IDREF attribute linkend references an unknown ID "package-options-in-nix-os-modules"
```

How can I properly refer to the headers/sections?
