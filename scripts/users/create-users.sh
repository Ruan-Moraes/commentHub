#!/bin/bash

# Script para criar 5 usuários com permissões no ComentHub

BASE_URL="http://localhost:8080/auth/register"

echo "Criando usuários no ComentHub..."

# Usuário 1 - Admin
echo "1. Criando usuário Admin..."
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{
    "name": "João Silva",
    "email": "joao.admin@comenthub.com",
    "password": "admin123456",
    "role": "admin",
    "permissions": ["read", "write", "delete", "manage_users", "manage_comments"]
  }' \
  $BASE_URL

echo -e "\n"

# Usuário 2 - Moderador
echo "2. Criando usuário Moderador..."
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Maria Santos",
    "email": "maria.moderator@comenthub.com",
    "password": "mod123456",
    "role": "moderator",
    "permissions": ["read", "write", "delete", "manage_comments"]
  }' \
  $BASE_URL

echo -e "\n"

# Usuário 3 - Editor
echo "3. Criando usuário Editor..."
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Carlos Oliveira",
    "email": "carlos.editor@comenthub.com",
    "password": "editor123456",
    "role": "editor",
    "permissions": ["read", "write", "edit_own_comments"]
  }' \
  $BASE_URL

echo -e "\n"

# Usuário 4 - Usuário Premium
echo "4. Criando usuário Premium..."
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Ana Costa",
    "email": "ana.premium@comenthub.com",
    "password": "premium123456",
    "role": "premium",
    "permissions": ["read", "write", "priority_support"]
  }' \
  $BASE_URL

echo -e "\n"

# Usuário 5 - Usuário Básico
echo "5. Criando usuário Básico..."
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Pedro Lima",
    "email": "pedro.user@comenthub.com",
    "password": "user123456",
    "role": "user",
    "permissions": ["read", "write"]
  }' \
  $BASE_URL

echo -e "\n"
echo "Todos os usuários foram criados com sucesso!"

