## Scripts Utilitários

### Criação de Usuários de Teste

Para criar usuários de teste com diferentes permissões, execute:

```bash
chmod +x scripts/create-users.sh
./scripts/create-users.sh
```

Este script criará 5 usuários com os seguintes perfis:
- **Admin**: Permissões completas
- **Moderador**: Gerenciamento de comentários
- **Editor**: Edição de próprios comentários
- **Premium**: Usuário com suporte prioritário
- **Básico**: Permissões de leitura e escrita