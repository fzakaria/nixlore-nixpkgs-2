From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Tue, 08 Aug 2023 10:30:09 +0000
Message-ID: <245789.c1669354127@nixpkgs.nixlore.dev>
In-Reply-To: <245789@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#issuecomment-1669354127
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Failed derivations

- [ ] TensorRT-8.6.0.12.Linux.x86_64-gnu.cuda-11.8.tar.gz.drv (derivation hash: j5b3vqwfq2ydzbgllrkpqh5d9njrzhmk)
  - https://gist.github.com/SomeoneSerge/7788e77f3e1312caf1c469c43fbc8e47
- [ ] linuxx64-23.2.0.10.tar.gz.drv (derivation hash: n9mf1gdzaw2qw7gcfcsphwn3hgmjqr5z)
  - https://gist.github.com/SomeoneSerge/1f61534794a259fe559647ebb5e40e6d
- [ ] TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: sdayyl861icp0wd777y5j7chnr1f2vhs)
  - https://gist.github.com/SomeoneSerge/a21e223d16e858fd8f768ab716479af7
- [ ] Mathematica_13.3.0_BNDL_LINUX.sh.drv (derivation hash: c1i2vddgkkajjwqc574gvcvhv2qi3bbd)
  - https://gist.github.com/SomeoneSerge/ac69ba60bd5dcdd62e896ceab798aa04
- [ ] ibtws_9542.jar.drv (derivation hash: ddxxjlaipv6p6ajhjc0a93vlxaqq5n48)
  - https://gist.github.com/SomeoneSerge/3a8f6edfbca44b32b7c16f49dc607252
- [ ] WolframEngine_13.2.0_LINUX.sh.drv (derivation hash: c3wn62hz3aai33l53hwrhp5fh892zwxs)
  - https://gist.github.com/SomeoneSerge/f90bd00a541392e0db2cb629ebaf5f47
- [ ] jdk-8u281-linux-x64.tar.gz.drv (derivation hash: ygb2l11v7zq9g4aa6nfi91bizgpd9s10)
  - https://gist.github.com/SomeoneSerge/be6199730e4c5715b7dd2901cd0c71d9
- [ ] linuxx64-23.7.0.17.tar.gz.drv (derivation hash: 8icn3ph3g27h1yb0idp9rwls2xg63ags)
  - https://gist.github.com/SomeoneSerge/0ada64bdb13e8e6101d462f70624246f
- [ ] TensorRT-8.5.2.2.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: kafa8qrrfp0fq4p93wpzb7fxn31l72ms)
  - https://gist.github.com/SomeoneSerge/aae3ed2aaa1864bbed0b810f06050f22
- [ ] Install_NDI_SDK_v5_Linux.tar.gz.drv (derivation hash: i8w41v0g87djfpvnaa5g6434hkj0ilnk)
  - https://gist.github.com/SomeoneSerge/af28b8781c662cf50faa62182511eb3a
- [ ] PI-linux-x64-1.8.9-1-20220518-c.tar.xz.drv (derivation hash: 5cfczk5j3dcdqvhq1007igps2wr0wdyw)
  - https://gist.github.com/SomeoneSerge/c8659827ec4e21b6be0796494f790435
- [ ] TensorRT-8.5.1.7.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: z0p5rhrilvalqkz2n0qda5zgrzqq12va)
  - https://gist.github.com/SomeoneSerge/a34b9e8c675bb4c12136446ec922a5b6
- [ ] lightgbm-3.3.5.drv (derivation hash: gh9r3dlzzcqlpggq6xz9idcyvcb2qkkp)
  - https://gist.github.com/SomeoneSerge/0ce003dbd10f18d67f54bafd93b4fdd9
- [ ] gifski-1.11.0.drv (derivation hash: llpf3ld5d4i0yw2l1d4p82aj2fjjvzfv)
  - https://gist.github.com/SomeoneSerge/11042bdd4474c4742fd502c20083608e
- [ ] gromacs-2023.2.drv (derivation hash: 4gki8vdg3c2aks4xyand7nqhxx193lai)
  - https://gist.github.com/SomeoneSerge/22a22fddd0f580f570554504969b4940
- [ ] python3.10-gumath-unstable-2019-08-01.drv (derivation hash: jd58dpv4xrj7mi47hv3dc5pmd94ajdph)
  - https://gist.github.com/SomeoneSerge/a7bc7ec7c66468921824bf67de247e79
- [ ] python3.11-camelot-py-0.11.0.drv (derivation hash: csq8krixsmpg4k3r272sqhp9ky43pwf4)
  - https://gist.github.com/SomeoneSerge/2e9433bd9b5c2b3fe09ef9698b2e0a6a
- [ ] cctag-1.0.3.drv (derivation hash: q4gj82lgkybikc9kzva18hkrl7nbdjk6)
  - https://gist.github.com/SomeoneSerge/cf7e3504f2b813df0e45fbbfe1e3c5f8
- [ ] image-editor-1.0.24.drv (derivation hash: 55qnkri2wxz7p6pk3gynalxvjkh919w6)
  - https://gist.github.com/SomeoneSerge/77c1d53901b51120bb664916d5f74604
- [ ] mauikit-imagetools-3.0.0.drv (derivation hash: 8hzcgp8h1kncf7d8xix3i5g0z17mm3qh)
  - https://gist.github.com/SomeoneSerge/31f0eda2d3335105b445562e905c8b88
- [ ] monado-unstable-2023-01-14.drv (derivation hash: dx90sm595960pdpfxjha67f9p64z1vgv)
  - https://gist.github.com/SomeoneSerge/b871e512785f3df08ef32b962cb33ef1
- [ ] nomacs-3.17.2206.drv (derivation hash: njaqi4v4chfpfrgibl54fjwwqm924d7n)
  - https://gist.github.com/SomeoneSerge/94d2218079bb6201efe4f6cd4c3be2b9
- [ ] opentrack-aruco-unstable-20190303.drv (derivation hash: acqb8wc78cqgw7q2hv8vwav20xnadk7j)
  - https://gist.github.com/SomeoneSerge/5e4414ceb53a41f6e37dd0a1bfe17c98
- [ ] openvino-2023.0.0.drv (derivation hash: 3qdcjbd9ik2kdp9j0jbiairmp9sz7d2i)
  - https://gist.github.com/SomeoneSerge/32a1001fada35a48ec44d62e92af6385
- [ ] openvino-2023.0.0.drv (derivation hash: vwcagscklm9vcb8nrch1a3asivwm57c8)
  - https://gist.github.com/SomeoneSerge/17ec7899d609454fc64b5a7d7e4b5349
- [ ] python3.10-qudida-0.0.4.drv (derivation hash: qgp992mln4m09vzgpl38bp056gz2jzsm)
  - https://gist.github.com/SomeoneSerge/4869e3b29a562f07b8c90fb0942340b8
- [ ] advanced-scene-switcher-1.23.0.drv (derivation hash: z0xz2q65cbfrmim575jk0blwdfj2yspr)
  - https://gist.github.com/SomeoneSerge/8a4426ec177807c49bd808528510b3c7
- [ ] obs-backgroundremoval-0.5.16.drv (derivation hash: xn5aksmf5nnzx3vifq9k9dsvaszvvb8q)
  - https://gist.github.com/SomeoneSerge/f560add496179f5e6bfd28b378830713
- [ ] python3.11-qudida-0.0.4.drv (derivation hash: qd0515aymj5jyqb6g6rxif3klasfg7rj)
  - https://gist.github.com/SomeoneSerge/e2aaefb80eb6bf2354bee156d19f125c
- [ ] python3.11-rednose-1.3.0.drv (derivation hash: w9hwn5vkvbg4hihjbcydngw6z40ls1i2)
  - https://gist.github.com/SomeoneSerge/73fc464bef4d38c6a34885e50f5e044b
- [ ] python3.11-torch-2.0.1.drv (derivation hash: 83wkywhw1f4zdbfz2nh4swmzdic18bhl)
  - https://gist.github.com/SomeoneSerge/0fffbcebd043162cf65efa1040fcf616
- [ ] redpanda-23.1.13.drv (derivation hash: pm6p2sbhfn903yccm36vr17vf6wc66zw)
  - https://gist.github.com/SomeoneSerge/f1fcf6ba73763ee9e5a2202a40a5f3e4
- [ ] suitesparse-4.4.4.drv (derivation hash: lsw4a2xy47c6bn54hlda89f7s3b0dxya)
  - https://gist.github.com/SomeoneSerge/b68ad4ef5118aa3d9712d1a4b9cb6882
- [ ] sunshine-0.20.0.drv (derivation hash: f6w3sysgasnxncqvwqwacmlp7d5cysgp)
  - https://gist.github.com/SomeoneSerge/73bc77d1af827caacf5197cd88b14f73
- [ ] openmvs-2.1.0.drv (derivation hash: x54xnpdfgl727m6bvxb3m1431hyilp1m)
  - https://gist.github.com/SomeoneSerge/fb4d694c4e456696f8dfb7f06f905fd7
- [ ] python3.10-OpenSfM-unstable-2022-03-10.drv (derivation hash: j5l37vijqh72nllig5xx45n1g1l8wgx0)
  - https://gist.github.com/SomeoneSerge/9bb349fc8b16a0d62d05bf4da06fd381
- [ ] DL_POLY_Classic-1.10.drv (derivation hash: n5y49y3yqnxf8jb9yzwi898lb922g88y)
  - https://gist.github.com/SomeoneSerge/79ce9bc7834bd5b74bb2b6d2c21b8b0c
- [ ] gromacs-2023.2.drv (derivation hash: qqm6x10a9i0sd76hf59dfibx0ar5n9jf)
  - https://gist.github.com/SomeoneSerge/7b5000c0f0c996a01d4ad5aa8ed33e19
- [ ] dbcsr-2.6.0.drv (derivation hash: 5lrf0yd0xqb9ghx0cjnz0v5i1g579rpv)
  - https://gist.github.com/SomeoneSerge/38bd816fe3de54bdba383af640510b8b
- [ ] petsc-3.19.2.drv (derivation hash: wckrasi8ai1ik6ykp97bl19k3x38q42z)
  - https://gist.github.com/SomeoneSerge/8a322078e86d3d9beb1a73936a390764
- [ ] gdal-3.7.1.drv (derivation hash: fdyc630zamcj920xhj2m6y6f6rscm31r)
  - https://gist.github.com/SomeoneSerge/ffa5250d632c53da295c475c5383fef1
- [ ] gdal-3.7.1.drv (derivation hash: s4f5wdyxc13bi2k6h8ig3vvi5p67322k)
  - https://gist.github.com/SomeoneSerge/cecff64b83e7817561fa36af4612ec03
- [ ] python3.10-torchaudio-2.0.2.drv (derivation hash: l76z0w5fy4cc6lb6vhmzaw3r6fcgrlid)
  - https://gist.github.com/SomeoneSerge/7fc39b80e6a273ac0624fbdb135a8154
- [ ] python3.10-qcodes-0.39.0.drv (derivation hash: rxh7qfh6diwf5sz5dfq0a7h09y10sfbs)
  - https://gist.github.com/SomeoneSerge/0a333a49ff4bf133461482498d8772d7
- [ ] python3.10-xformers-0.0.20.drv (derivation hash: n43hi4prwfwmpfsmz019h1rdncc114qa)
  - https://gist.github.com/SomeoneSerge/dc95c7dff34689bb96d3905ba33de347
- [ ] python3.11-OpenSfM-unstable-2022-03-10.drv (derivation hash: iy6sv8yl3b9w6w2pw4dplnm5fa8swmxq)
  - https://gist.github.com/SomeoneSerge/b1f1b2d42ef0b8f0d6e1917399519a94
- [ ] python3.11-mmengine-0.7.4.drv (derivation hash: cy2zy2n4rmiq5yrd7rhgm7jj76is2dn8)
  - https://gist.github.com/SomeoneSerge/e6c39144e55aba9bc5f6c8939a80c83e
- [ ] hoomd-blue-2.3.4.drv (derivation hash: yddam219qgaxi6svzl5f2cynnc7yc1j4)
  - https://gist.github.com/SomeoneSerge/bde02c381fd11ca4973edbb7589200d1
- [ ] python3.11-nianet-1.1.4.drv (derivation hash: x29xprdlb50l68wvfjwgf5zzibgvfa4i)
  - https://gist.github.com/SomeoneSerge/de65742c7d35fbbe4e23f501845f3907
- [ ] python3.10-pytorch-metric-learning-2.2.0.drv (derivation hash: psxqjsis25v93d9m34cjkfnlzc26yzb7)
  - https://gist.github.com/SomeoneSerge/1fbd8de2b859743187df3a4308c09fdc
- [ ] python3.11-torchaudio-2.0.2.drv (derivation hash: pf0zk40wpkbyid68d8vfv2928s59zkwq)
  - https://gist.github.com/SomeoneSerge/365e74c58bc15bd950e8ea988988344b
- [ ] python3.11-skorch-0.14.0.drv (derivation hash: jrs8lbd4k43cdja9bgsahw1lkgj88pz5)
  - https://gist.github.com/SomeoneSerge/936a5f103de3176707bc49702ce5d140
- [ ] python3.11-torchinfo-1.7.2.drv (derivation hash: 4fadzd50q7znpjcqnx2db3rjrmq9xpv3)
  - https://gist.github.com/SomeoneSerge/5d69675b34e393ec4e80235877f4c60e
- [ ] python3.11-xformers-0.0.20.drv (derivation hash: kjg2wqsxx2c66x756zszkv75iasvjllv)
  - https://gist.github.com/SomeoneSerge/26c0e50e89af255a877c4cdab7d45835
- [ ] python3.11-apptools-5.1.0.drv (derivation hash: b7mccsdi0h0x53kisbwifhabg0rc588b)
  - https://gist.github.com/SomeoneSerge/a53a4cb78ceb3a614631962e92c0afd9
- [ ] rtabmap-0.21.0.drv (derivation hash: sm5v0wg94jwx5jlz25cwi72350wqyijd)
  - https://gist.github.com/SomeoneSerge/f41efc682535db06a4d0d69ca4c858f1
- [ ] python3.11-pytorch-metric-learning-2.2.0.drv (derivation hash: 619ch7x7rvmnxwm0vd8gf51cy45f60aa)
  - https://gist.github.com/SomeoneSerge/72531fae88f230d313a0dbf5f9e0e8e0
- [ ] python3.11-jmp-unstable-2021-10-03.drv (derivation hash: 73q2crnim06kzxbzvrszcn352ac0c7xz)
  - https://gist.github.com/SomeoneSerge/aea8311b3c9a1cf9453d07717aae7689
- [ ] ueberzugpp-2.8.9.drv (derivation hash: kxfx79sdb1dbk14vqiwraqpqla6nwzcn)
  - https://gist.github.com/SomeoneSerge/4bcd043a44aabc1c81aef87e649d4136
- [ ] xpano-0.16.1.drv (derivation hash: f5msr8ynf19wzlq2cpd5vmrmj3107slz)
  - https://gist.github.com/SomeoneSerge/64e009b46b58e5c92b1424f4b1ea63f2
- [ ] elpa-2023.05.001.drv (derivation hash: pjx5zv9i89y3xi8wnf7278l3a9cb2314)
  - https://gist.github.com/SomeoneSerge/02fd2c659519c358e5291d8a7decc76a
- [ ] python3.10-gpt-2-simple-0.8.1.drv (derivation hash: 30llz6dsd2v6gy4zbz7n3z61s4z9axpg)
  - https://gist.github.com/SomeoneSerge/8b3dc839cbb01fba8a2f382fb008a737
- [ ] python3.10-skrl-0.10.2.drv (derivation hash: ksx116iw1ljlyi98a87lnzg3f2zpd0xv)
  - https://gist.github.com/SomeoneSerge/3bacdebe27083c1fa4f77b3f80c504bf
- [ ] xyce-7.6.0.drv (derivation hash: s82qgzaipz5k65rh39ca6ncbzanwl4l7)
  - https://gist.github.com/SomeoneSerge/3ee82d8417ce8f56da43f7c517d79bdd
- [ ] python3.11-botorch-0.8.5.drv (derivation hash: c7mn3355mg7xs2zgqqbaq1i1bbbniam8)
  - https://gist.github.com/SomeoneSerge/5a6c9334971b34e09dbed495bc2a18d2
