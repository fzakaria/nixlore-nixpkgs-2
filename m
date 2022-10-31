From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Mon, 31 Oct 2022 13:10:43 +0000
Message-ID: <127844.c1297066702@nixpkgs.nixlore.dev>
In-Reply-To: <127844@nixpkgs.nixlore.dev>
References: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844#issuecomment-1297066702
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you consider the rest of the URL secret, the limitation is then in duplicity, and I think the current module is not limiting. I'm inclined to close this issue, unless you disagree.
