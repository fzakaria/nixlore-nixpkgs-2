From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leftwm: fix to also patchelf lefthk-worker
Date: Tue, 21 Mar 2023 11:22:52 +0000
Message-ID: <197018.c1477665721@nixpkgs.nixlore.dev>
In-Reply-To: <197018@nixpkgs.nixlore.dev>
References: <197018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197018#issuecomment-1477665721
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set-rpath instead of add seems weird here. But it's an existing thing and it works so 🤷
