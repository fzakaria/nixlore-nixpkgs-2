From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade lensfun to 0.3.3
Date: Sat, 24 Dec 2022 09:05:19 +0000
Message-ID: <207531.c1364492391@nixpkgs.nixlore.dev>
In-Reply-To: <207531@nixpkgs.nixlore.dev>
References: <207531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207531#issuecomment-1364492391
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is newer but it is not a higher release. [0.3.95](https://github.com/lensfun/lensfun/commit/b7c7e49a3601690f3225b99a0acbe7272fe68bfa) is on `master` branch and it is a pre-release for 0.4. [0.3.3](https://github.com/lensfun/lensfun/commit/049511abc90582a9d96bf1f27354d8a675b6799c) is a stable release.

I am not sure if downgrading is feasible, see the 0.3.95 change log:

> * Due to the previous changes, the database format is now at version 2.
