# Docker方式
>- 文件全在 /root/src 目录下

- 下拉镜像 `docker pull hub.baidubce.com/varcoin/varcoin:1.0-alpha`
- 构建容器 `docker run --name test -it hub.baidubce.com/varcoin/varcoin:1.0-alpha`
    - 容器会在启动时自动运行 ./root/src/varcoind
- 登录容器 `docker exec -it test bash`
    - 打开钱包程序 `docker exec -it  var1 ./root/src/simplewallet`
    - 挖矿: 登录容器后执行 `./root/src/miner --address 钱包 &` 然后退出即可


