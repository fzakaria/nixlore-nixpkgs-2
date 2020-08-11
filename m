From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: support building on darwin
Date: Tue, 11 Aug 2020 18:12:19 +0000
Message-ID: <94873.c672152265@nixpkgs.nixlore.dev>
In-Reply-To: <94873@nixpkgs.nixlore.dev>
References: <94873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94873#issuecomment-672152265
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like `CGO` is disabled on linux builds as well, so I might as well just keep it consistent.
