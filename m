From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music-gtk: init at 1.2.2
Date: Wed, 10 Nov 2021 09:40:50 +0000
Message-ID: <145320.c964949714@nixpkgs.nixlore.dev>
In-Reply-To: <145320@nixpkgs.nixlore.dev>
References: <145320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145320#issuecomment-964949714
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you squash the commits? https://www.internalpointers.com/post/squash-commits-into-one-git

Also you can run nixpkgs-fmt over the file

```
nix-shell -p nixpkgs-fmt
nixpkgs-fmt your-file
```
