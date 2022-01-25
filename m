From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: pin pyparsing at 2.4.7
Date: Tue, 25 Jan 2022 13:28:08 +0000
Message-ID: <156702.r862276434@nixpkgs.nixlore.dev>
In-Reply-To: <156702@nixpkgs.nixlore.dev>
References: <156702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156702#pullrequestreview-862276434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds OK to me.

It fixes the test.  As `gixy` appears to be leaf application (and rarely referenced), I don't expect risk of the older version clashing with somewhere else.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
