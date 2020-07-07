From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.reportlab: 3.5.42 -> 3.5.44
Date: Tue, 07 Jul 2020 16:36:44 +0000
Message-ID: <92493.r444064868@nixpkgs.nixlore.dev>
In-Reply-To: <92493@nixpkgs.nixlore.dev>
References: <92493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92493#pullrequestreview-444064868
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

fixed cnvkit in a different PR, sasview broken on master
```
https://github.com/NixOS/nixpkgs/pull/92493
3 packages failed to build:
python37Packages.cnvkit python38Packages.cnvkit sasview

19 packages built:
actdiag asciidoc-full-with-plugins hocr-tools hplip hplipWithPlugin hplipWithPlugin_3_16_11 hplipWithPlugin_3_18_5 hplip_3_16_11 hplip_3_18_5 ocrmypdf python27Packages.hocr-tools python27Packages.reportlab python27Packages.xhtml2pdf python37Packages.actdiag python37Packages.hocr-tools python37Packages.reportlab python37Packages.xhtml2pdf python38Packages.reportlab python38Packages.xhtml2pdf
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
