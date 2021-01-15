From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: check-meta: should we explicitly state broken reason?
Date: Fri, 15 Jan 2021 12:02:46 +0000
Message-ID: <109424.c760902392@nixpkgs.nixlore.dev>
In-Reply-To: <109424@nixpkgs.nixlore.dev>
References: <109424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109424#issuecomment-760902392
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an open draft to allow specifying a descriptive error message in `meta.broken`

#109407

This feature will be very useful to improve handling of `disabled` Python packages (#48663).
