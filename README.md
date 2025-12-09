# Sistema de Atendimento Médico -- Neo4j

Este projeto modela um sistema simples de atendimento médico utilizando
**Neo4j** e a linguagem **Cypher**.\
A modelagem inclui médicos, hospitais, planos de saúde, pacientes,
especialidades e histórico de consultas.

## 1. Estrutura do Projeto

    neo4j-medical-system/
    ├── model.cypher
    ├── consultas.cypher
    └── README.md

## 2. Tecnologias Utilizadas

-   Neo4j 5+
-   Cypher Query Language
-   Docker (opcional)

## 3. Como Executar o Projeto

### Opção A --- Neo4j Local com Docker

```bash
    docker run -d   --name neo4j   -p 7474:7474 -p 7687:7687   -e NEO4J_AUTH=neo4j/senha123   -e NEO4JLABS_PLUGINS='["apoc"]'   -e "NEO4J_dbms_security_procedures_unrestricted=apoc.*"   neo4j:5

```

Acesse: http://localhost:7474

### Opção B --- Neo4j AuraDB (nuvem)

1.  Criar instância em https://console.neo4j.io\
2.  Conectar usando as credenciais

## 4. Importando os Scripts

Abra o Neo4j Browser e execute:

### Script de modelagem

Conteúdo do arquivo `model.cypher`

### Script de consultas

Conteúdo de `consultas.cypher`

## 5. Gerando o Diagrama

Execute:

    MATCH (n)-[r]->(m)
    RETURN n, r, m;

Clique em **Graph** no painel de visualização.

## 6. Modelo Conceitual (Resumo)

-   Medico, Paciente, Hospital, Plano, Especialidade
-   Relacionamentos:
    -   TEM_ESPECIALIDADE
    -   ATENDE_EM
    -   ACEITA_PLANO
    -   TEM_PLANO
    -   FEZ_CONSULTA (com data)

## 7. Consultas Implementadas

As consultas incluem: - Médicos por especialidade - Médicos por plano -
Hospitais com médicos - Consultas por paciente - Especialidades por
hospital - Médicos que atendem o plano do paciente - Total de consultas
por médico

## 8. Observações

O script limpa o banco antes de recriar os dados:

    MATCH (n) DETACH DELETE n
