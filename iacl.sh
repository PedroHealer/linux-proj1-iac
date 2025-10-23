#!/bin/bash

echo "Criando os diretórios"

mkdir /publico
mkdir /dirc
mkdir /prof
mkdir /sect

echo "Criando os grupos de usuários"

groupadd GRP_DIRC
groupadd GRP_PROF
groupadd GRP_SECT

echo "Criando Usuários"

useradd linda -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_DIRC
useradd suzi -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_DIRC
useradd serafina -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_DIRC

useradd joana -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_PROF
useradd davi -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_PROF
useradd cristovan -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_PROF

useradd mario -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SECT
useradd lucas -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SECT
useradd maria -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SECT


echo "Especificando permissões dos diretórios aos respectivos usuários"

chown root:GRP_DIRC /dirc
chown root:GRP_PROF /prof
chown root:GRP_SECT /sect

chmod 770 /dirc
chmod 770 /prof
chmod 770 /sect
chmod 777 /publico

echo "Fim"
