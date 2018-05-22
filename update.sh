# 将笔记仓库, 转换成wiki方式
# 要求, 去除无关文件, 刷新侧边栏文件
# 步骤, 先将原仓库克隆下来, 删除无关文件, 然后将文件丢上来, 目录使用原仓库中的生成

# 特殊文件,需要删除
files='_config.yml LICENSE'
# 需要保留的文件
backups='_Footer.md'

# 清理当前仓库
clean(){
    for ba in $backups; do
        mv $ba ${ba}l
    done 
    folders=`ls -d */`
    for fold in $folders; do
        rm -rf $fold
    done
    for file in $files; do
        rm -f $file
    done
    rm -f *.md

    for ba in $backups; do
        mv ${ba}l $ba
    done 
}

# 拉取最新笔记
pull(){
    # git clone --depth 1 git@github.com:Kuangcp/Notes.git
    git clone --depth 1 https://gitee.com/kcp1104/Notes.git
    cd Notes && python3 create_tree.py -w && cd ..
    mv Notes/* .
    rm -rf Notes
}

# TODO 调整文件, 删除不必要文件, 完成, 推送
afterClean(){
    files=$files' Article/backup Process.md SUMMARY.md create_tree.py '
    # echo $files
    for file in $files; do
        rm -rf $file
    done
    mv README.md Home.md
    # 递归删除所有readme文件
    find  .  -name  'README.md'  -type  f  -print  -exec  rm  -rf  {} \;
}

clean
pull
afterClean


