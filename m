From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add udev rules
Date: Tue, 23 Aug 2022 14:56:39 +0000
Message-ID: <188025.r1082335754@nixpkgs.nixlore.dev>
In-Reply-To: <188025@nixpkgs.nixlore.dev>
References: <188025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188025#pullrequestreview-1082335754
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build failed, can you please fix?
https://github.com/NixOS/nixpkgs/pull/188025/checks?check_run_id=7975963986
```
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/gs_gcm_hello_world.elf
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/rpcsp.elf
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/gs_gcm_basic_triangle.elf
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/spurs_test.self
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/gs_gcm_handle_system_cmd.elf
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/dump_stack.elf
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/gs_gcm_cube.elf
       > -- Installing: /nix/store/vkfxq34ry968dl7jik4xwgx06a7gah0w-rpcs3-0.0.23-13907-cdef752a9/share/rpcs3/test/pad_test.elf
       > install: cannot stat '99-ds3-controllers.rules': No such file or directory
       For full logs, run 'nix log /nix/store/gjmbq2grhrqy560xwq3f8nf41ipq7vnd-rpcs3-0.0.23-13907-cdef752a9.drv'.
```
