From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 3.0.5 -> 3.0.7
Date: Tue, 01 Nov 2022 16:07:21 +0000
Message-ID: <198999.c1298765004@nixpkgs.nixlore.dev>
In-Reply-To: <198999@nixpkgs.nixlore.dev>
References: <198999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198999#issuecomment-1298765004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch updated here is also used by `quictls` and now fails to apply there.  But I assume it's also vulnerable and we need to update it soon, and might even make the patch apply again by itself :-)
