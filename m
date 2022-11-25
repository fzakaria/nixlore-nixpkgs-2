From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build with musl
Date: Fri, 25 Nov 2022 09:33:22 +0000
Message-ID: <202618.c1327211538@nixpkgs.nixlore.dev>
In-Reply-To: <202618@nixpkgs.nixlore.dev>
References: <202618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202618#issuecomment-1327211538
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it perhaps supposed to be backported to release-22.11 AND release-22.05? Currently it's only being backported to release-22.05, which seems wrong.
