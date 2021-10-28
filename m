From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage: support pname+version for wrapType2
Date: Thu, 28 Oct 2021 11:56:05 +0000
Message-ID: <143347.c953774167@nixpkgs.nixlore.dev>
In-Reply-To: <143347@nixpkgs.nixlore.dev>
References: <143347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143347#issuecomment-953774167
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it should probably throw an error if both pname and name are unset
