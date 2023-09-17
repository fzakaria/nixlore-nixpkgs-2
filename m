From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/machine-info: init
Date: Sun, 17 Sep 2023 15:17:58 +0000
Message-ID: <253451.r1630090141@nixpkgs.nixlore.dev>
In-Reply-To: <253451@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451#pullrequestreview-1630090141
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I did not know that this exists. This is a nice feature. 

A general comment here:
Parts of the descriptions of the options are copied verbatim from the systemd website. While I do not think that is a huge problem, it  may formally violate freedesktop.org's copyright, specially because it is not marked as a copy. I could not find a license for their homepage text, but we would republish the text there under the MIT license.
I would recommend to change the wording a bit and link to their home page for a detailed description.
