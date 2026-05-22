# ☁️ Infraestrutura Cloud e Deploy - Marco Zero Cosméticos

## 🎯 O Projeto

Este repositório contém a arquitetura e os scripts de configuração para o provisionamento de um ambiente de homologação em nuvem (Microsoft Azure) para um e-commerce. O objetivo principal foi migrar uma infraestrutura On-Premise legada para o modelo IaaS, separando as camadas de aplicação e banco de dados para garantir alta disponibilidade e segurança.

## 🏗️ Arquitetura Implementada

![Network diagram showing Azure VNet with segregated app and data subnets, public and private NSGs, VM-APP running Nodejs and Nginx in the app subnet, VM-DB running MySQL without a public IP in the data subnet, and labeled connections for HTTP 80, SSH 22, MySQL 3306, and SSH Bastion 22. The diagram includes text labels vnet-marcozero 10.0.0.0/16, app-subnet 10.0.1.0/24, data-subnet 10.0.2.0/24, NSG-Public, NSG-Private, VM-APP, and VM-DB, presented in a neutral technical schematic style.](docs/diagrama.jpeg)

### A infraestrutura foi desenhada utilizando Virtual Networks (VNet) com sub-redes segregadas:

- App-Subnet (Vitrine): Máquina Virtual Ubuntu rodando Node.js gerenciado pelo PM2, com Nginx atuando como Reverse Proxy recebendo tráfego HTTP/HTTPS.
- Data-Subnet (Cofre): Máquina Virtual Ubuntu rodando MySQL. Sem IP Público, totalmente isolada da internet.

## 🔒 Destaques de Segurança (Bastion Host)

Para garantir o princípio do menor privilégio, o banco de dados não possui IP público e a porta 3306 é restrita pelo Network Security Group (NSG) apenas para a rede interna. A administração do banco é feita utilizando a VM de Aplicação como um Bastion Host (Jump Box) via SSH.

## 💻 Tecnologias Utilizadas

- Cloud: Microsoft Azure (Virtual Machines, VNets, NSG)
- OS: Ubuntu Server 22.04 LTS
- Web Server/Proxy: Nginx
- Backend: Node.js + PM2
- Database: MySQL 8
