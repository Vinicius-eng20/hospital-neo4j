// 1. Médicos de uma especialidade específica
MATCH (m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade {nome:"Pediatra"})
RETURN m.nome;


// 2. Médicos que aceitam um determinado plano
MATCH (m:Medico)-[:ACEITA_PLANO]->(p:Plano {nome:"Unimed"})
RETURN m.nome;


// 3. Hospitais e os médicos que atendem neles
MATCH (m:Medico)-[:ATENDE_EM]->(h:Hospital)
RETURN h.nome AS hospital, collect(m.nome) AS medicos;


// 4. Todas as consultas de um paciente
MATCH (p:Paciente {nome:"Lucas"})-[c:FEZ_CONSULTA]->(m)
RETURN m.nome AS medico, c.data
ORDER BY c.data;


// 5. Especialidades disponíveis em um hospital
MATCH (h:Hospital {nome:"Hospital Central"})<-[:ATENDE_EM]-(m:Medico)-[:TEM_ESPECIALIDADE]->(e)
RETURN DISTINCT e.nome;


// 6. Médicos que aceitam o plano de saúde de um paciente
MATCH (pac:Paciente {nome:"Aline"})-[:TEM_PLANO]->(p:Plano)
MATCH (m:Medico)-[:ACEITA_PLANO]->(p)
RETURN m.nome;


// 7. Total de consultas realizadas por médico
MATCH (:Paciente)-[c:FEZ_CONSULTA]->(m:Medico)
RETURN m.nome, COUNT(c) AS total_consultas
ORDER BY total_consultas DESC;
