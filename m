From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [21.05] Staging next
Date: Mon, 14 Jun 2021 05:52:46 +0000
Message-ID: <126251.c860387576@nixpkgs.nixlore.dev>
In-Reply-To: <126251@nixpkgs.nixlore.dev>
References: <126251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126251#issuecomment-860387576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that is needed.  Typically the phase of jobset just discovering builds already in cache is quite fast.  EDIT: it seemed (mostly?) done when I first posted this comment already.
