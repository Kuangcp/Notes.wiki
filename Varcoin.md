# Varcoin项目

## Docker方式
>- 文件全在 /root/build 目录下

- 下拉镜像 `docker pull hub.baidubce.com/varcoin/varcoin:1.59`
- 构建容器 `docker run --name test -it hub.baidubce.com/varcoin/varcoin:1.59`
    - 容器会在启动时自动运行 ./root/build/varcoind
- 登录容器 `docker exec -it test bash`
    - 打开钱包程序 `docker exec -it  var1 ./root/build/simplewalletd`


