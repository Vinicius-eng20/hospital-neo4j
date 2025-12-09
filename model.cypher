// ============================
// LIMPAR O BANCO
// ============================
MATCH (n) DETACH DELETE n;



// ============================
// CRIAR ESPECIALIDADES
// ============================
CREATE (:Especialidade {nome: "Pediatra"});
CREATE (:Especialidade {nome: "Oftalmologista"});
CREATE (:Especialidade {nome: "Cardiologista"});



// ============================
// CRIAR MÉDICOS
// ============================
CREATE (:Medico {nome: "Dr. João"});
CREATE (:Medico {nome: "Dra. Ana"});
CREATE (:Medico {nome: "Dr. Carlos"});
CREATE (:Medico {nome: "Dra. Beatriz"});
CREATE (:Medico {nome: "Dr. Ricardo"});
CREATE (:Medico {nome: "Dra. Fernanda"});



// ============================
// ASSOCIAR MÉDICOS → ESPECIALIDADES
// ============================
MATCH (m:Medico {nome:"Dr. João"}), (e:Especialidade {nome:"Pediatra"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome:"Dra. Ana"}), (e:Especialidade {nome:"Oftalmologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome:"Dr. Carlos"}), (e:Especialidade {nome:"Cardiologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome:"Dra. Beatriz"}), (e:Especialidade {nome:"Pediatra"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome:"Dr. Ricardo"}), (e:Especialidade {nome:"Oftalmologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome:"Dra. Fernanda"}), (e:Especialidade {nome:"Cardiologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);



// ============================
// CRIAR HOSPITAIS
// ============================
CREATE (:Hospital {nome: "Hospital Central"});
CREATE (:Hospital {nome: "Clínica Santa Luzia"});
CREATE (:Hospital {nome:"Hospital Vida"});
CREATE (:Hospital {nome:"Clínica Esperança"});
CREATE (:Hospital {nome:"Hospital Universitário"});



// ============================
// ASSOCIAR MÉDICOS → HOSPITAIS
// ============================
MATCH (m:Medico {nome:"Dr. João"}), (h:Hospital {nome:"Hospital Central"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome:"Dra. Ana"}), (h:Hospital {nome:"Clínica Santa Luzia"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome:"Dr. Carlos"}), (h:Hospital {nome:"Hospital Vida"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome:"Dra. Beatriz"}), (h:Hospital {nome:"Clínica Esperança"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome:"Dr. Ricardo"}), (h:Hospital {nome:"Hospital Universitário"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome:"Dra. Fernanda"}), (h:Hospital {nome:"Hospital Central"})
CREATE (m)-[:ATENDE_EM]->(h);



// ============================
// CRIAR PLANOS DE SAÚDE
// ============================
CREATE (:Plano {nome: "Unimed"});
CREATE (:Plano {nome: "Amil"});
CREATE (:Plano {nome: "SulAmérica"});



// ============================
// ASSOCIAR MÉDICOS → PLANOS
// ============================

// Dr. João – Unimed, Amil
MATCH (m:Medico {nome:"Dr. João"}), (p:Plano {nome:"Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);
MATCH (m:Medico {nome:"Dr. João"}), (p:Plano {nome:"Amil"})
CREATE (m)-[:ACEITA_PLANO]->(p);

// Dra. Ana – SulAmérica
MATCH (m:Medico {nome:"Dra. Ana"}), (p:Plano {nome:"SulAmérica"})
CREATE (m)-[:ACEITA_PLANO]->(p);

// Dr. Carlos – Unimed
MATCH (m:Medico {nome:"Dr. Carlos"}), (p:Plano {nome:"Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);

// Dra. Beatriz – Amil
MATCH (m:Medico {nome:"Dra. Beatriz"}), (p:Plano {nome:"Amil"})
CREATE (m)-[:ACEITA_PLANO]->(p);

// Dr. Ricardo – Unimed, SulAmérica
MATCH (m:Medico {nome:"Dr. Ricardo"}), (p:Plano {nome:"Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);
MATCH (m:Medico {nome:"Dr. Ricardo"}), (p:Plano {nome:"SulAmérica"})
CREATE (m)-[:ACEITA_PLANO]->(p);

// Dra. Fernanda – todos
MATCH (m:Medico {nome:"Dra. Fernanda"}), (p:Plano)
CREATE (m)-[:ACEITA_PLANO]->(p);



// ============================
// CRIAR PACIENTES
// ============================
CREATE (:Paciente {nome:"Lucas"});
CREATE (:Paciente {nome:"Mariana"});
CREATE (:Paciente {nome:"Gabriel"});
CREATE (:Paciente {nome:"Fernanda"});
CREATE (:Paciente {nome:"Aline"});



// ============================
// ASSOCIAR PACIENTES → PLANOS
// ============================
MATCH (p:Paciente {nome:"Lucas"}), (pl:Plano {nome:"Unimed"})
CREATE (p)-[:TEM_PLANO]->(pl);

MATCH (p:Paciente {nome:"Mariana"}), (pl:Plano {nome:"Amil"})
CREATE (p)-[:TEM_PLANO]->(pl);

MATCH (p:Paciente {nome:"Gabriel"}), (pl:Plano {nome:"SulAmérica"})
CREATE (p)-[:TEM_PLANO]->(pl);

MATCH (p:Paciente {nome:"Fernanda"}), (pl:Plano {nome:"Unimed"})
CREATE (p)-[:TEM_PLANO]->(pl);

MATCH (p:Paciente {nome:"Aline"}), (pl:Plano {nome:"Amil"})
CREATE (p)-[:TEM_PLANO]->(pl);



// ============================
// CRIAR CONSULTAS (10)
// ============================

// Lucas
MATCH (p:Paciente {nome:"Lucas"}),(m:Medico {nome:"Dr. João"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-01-10"}]->(m);

MATCH (p:Paciente {nome:"Lucas"}),(m:Medico {nome:"Dra. Fernanda"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-03-05"}]->(m);

// Mariana
MATCH (p:Paciente {nome:"Mariana"}),(m:Medico {nome:"Dra. Ana"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-01-15"}]->(m);

MATCH (p:Paciente {nome:"Mariana"}),(m:Medico {nome:"Dr. João"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-03-10"}]->(m);

// Gabriel
MATCH (p:Paciente {nome:"Gabriel"}),(m:Medico {nome:"Dr. Carlos"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-02-01"}]->(m);

MATCH (p:Paciente {nome:"Gabriel"}),(m:Medico {nome:"Dra. Ana"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-03-15"}]->(m);

// Fernanda
MATCH (p:Paciente {nome:"Fernanda"}),(m:Medico {nome:"Dra. Beatriz"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-02-20"}]->(m);

MATCH (p:Paciente {nome:"Fernanda"}),(m:Medico {nome:"Dr. Carlos"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-04-01"}]->(m);

// Aline
MATCH (p:Paciente {nome:"Aline"}),(m:Medico {nome:"Dr. Ricardo"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-03-01"}]->(m);

MATCH (p:Paciente {nome:"Aline"}),(m:Medico {nome:"Dra. Beatriz"})
CREATE (p)-[:FEZ_CONSULTA {data:"2024-04-20"}]->(m);
