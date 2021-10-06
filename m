From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-plugins: use runCommandLocal instead of mkDerivation
Date: Wed, 06 Oct 2021 19:30:47 +0000
Message-ID: <134899.c936971127@nixpkgs.nixlore.dev>
In-Reply-To: <134899@nixpkgs.nixlore.dev>
References: <134899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134899#issuecomment-936971127
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not getting back on this sooner. The system died because of the rebuild to test this. I'm on a less anemic machine now and it looks like my overlaying of `bitlbee-plugins` isn't doing anything. It doesn't result in a rebuild.

Hence, how do I actually test this?
