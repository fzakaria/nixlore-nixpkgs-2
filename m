From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: Stop using versioned config dirs
Date: Mon, 31 Aug 2020 14:46:41 +0000
Message-ID: <95358.c683825817@nixpkgs.nixlore.dev>
In-Reply-To: <95358@nixpkgs.nixlore.dev>
References: <95358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95358#issuecomment-683825817
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not convinced this is a good idea. What are we going to do when fontconfig changes in a backwards-incompatible way again in the future?
