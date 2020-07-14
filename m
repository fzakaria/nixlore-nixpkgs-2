From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.azure-core: 1.6.0 -> 1.7.0
Date: Tue, 14 Jul 2020 19:31:24 +0000
Message-ID: <93092.r448403005@nixpkgs.nixlore.dev>
In-Reply-To: <93092@nixpkgs.nixlore.dev>
References: <93092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93092#pullrequestreview-448403005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/93092
1 package failed to build:
python37Packages.azure-identity

17 packages built:
azure-cli python37Packages.azure-core python37Packages.azure-keyvault python37Packages.azure-keyvault-certificates python37Packages.azure-keyvault-keys python37Packages.azure-keyvault-secrets python37Packages.azure-mgmt-core python37Packages.azure-multiapi-storage python37Packages.azure-storage-file-share python38Packages.azure-core python38Packages.azure-keyvault python38Packages.azure-keyvault-certificates python38Packages.azure-keyvault-keys python38Packages.azure-keyvault-secrets python38Packages.azure-mgmt-core python38Packages.azure-multiapi-storage python38Packages.azure-storage-file-share
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
