From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: Optionally build with libxcrypt
Date: Tue, 02 Mar 2021 14:25:36 +0000
Message-ID: <114794.r601872212@nixpkgs.nixlore.dev>
In-Reply-To: <114794@nixpkgs.nixlore.dev>
References: <114794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114794#pullrequestreview-601872212
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` (no changes) & manually with ``withLibxcrypt ? true``. /nix/store/hdn5jf56f8smb7z0w0jjwr85hw5rxyji-linux-pam-1.5.1

On a side note, this package could use a maintainer.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
