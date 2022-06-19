From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bintray/JCenter are going offline on 1st of May
Date: Sun, 19 Jun 2022 12:31:09 +0000
Message-ID: <111896.c1159712806@nixpkgs.nixlore.dev>
In-Reply-To: <111896@nixpkgs.nixlore.dev>
References: <111896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111896#issuecomment-1159712806
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the 3 fixes above, the only 2 outstading issues are present in:
* `pkgs/tools/typesetting/asciidoctorj/default.nix`
* `pkgs/applications/editors/eclipse/plugins.nix`

I updated the OP to reflect the current state
