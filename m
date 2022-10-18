From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [22.05] firefox-{,bin-}unwrapped: 105.0.3 -> 106.0; firefox-esr-102-unwrapped: 102.3.0esr -> 102.4.0esr
Date: Tue, 18 Oct 2022 18:07:30 +0000
Message-ID: <196618.c1282808137@nixpkgs.nixlore.dev>
In-Reply-To: <196618@nixpkgs.nixlore.dev>
References: <196618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196618#issuecomment-1282808137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox` won't build for me:
```
/nix/store/wm43yaxppyf04k7vg26k1098k69xmsh5-dump_syms-1.0.1/bin/dump_syms --inlines /build/firefox-1>
error: Found argument '--inlines' which wasn't expected, or isn't valid in this context
```
