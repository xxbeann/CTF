#!/bin/bash

# 1. 패키지 목록 업데이트
echo "[+] Updating apt repositories..."
sudo apt-get update -y

# 2. 필수 시스템 패키지 설치
# build-essential: gcc, make 등
# gcc-multilib: 32비트 바이너리 실행 지원
# libssl-dev, libffi-dev: pwntools 설치 의존성
# ruby: one_gadget 설치용
echo "[+] Installing essential packages..."
sudo apt-get install -y python3 python3-pip python3-dev git libssl-dev libffi-dev build-essential gdb gcc-multilib nasm curl ruby-full tmux vim

# 3. Python pip 업그레이드 및 Pwntools 설치
echo "[+] Installing Pwntools & ROPgadget..."
python3 -m pip install --upgrade pip
python3 -m pip install pwntools ROPgadget

# 4. one_gadget 설치 (Ruby gem)
# libc에서 쉘을 실행시키는 주소를 한방에 찾아주는 도구 (매우 유용)
echo "[+] Installing one_gadget..."
sudo gem install one_gadget

# 5. GDB 플러그인 (pwndbg) 설치
# 드림핵 강의에서 주로 사용하는 디버거 환경
echo "[+] Installing Pwndbg..."
if [ -d "./pwndbg" ]; then
    rm -rf ./pwndbg
fi
git clone https://github.com/pwndbg/pwndbg
cd pwndbg
./setup.sh

echo "[+] All Setup Complete! Good Luck!"
