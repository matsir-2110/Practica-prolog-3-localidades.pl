% Hechos
persona(maria).
persona(juan).
persona(renata).

localidad_de(chaco,resistencia).
localidad_de(corrientes,goya).
localidad_de(misiones,posadas).
localidad_de(colonia,colonia_del_sacramento).
localidad_de(departamento_central,asuncion).

nacido_en(resistencia, maria).
nacido_en(goya, juan).
nacido_en(asuncion, renata).


% Reglas
verificar_argentina(Pais,Prov,Ciu,Nom) :- 
  Pais == argentina,
  localidad_de(Prov,Ciu),
  nacido_en(Ciu,Nom).
  
verificar_uruguay(Pais,Prov,Ciu,Nom) :- 
  Pais == paraguay,
  localidad_de(Prov,Ciu),
  nacido_en(Ciu,Nom).

verificar_paraguay(Pais,Prov,Ciu,Nom) :- 
  Pais == uruguay,
  localidad_de(Prov,ciu),
  nacido_en(Ciu,Nom).

verificar_la_provincia(Prov,Ciu,Nom) :- 
  nacido_en(Ciu,Nom),
  localidad_de(Prov,Ciu).


% Definir las reglas y hechos para responder las siguientes preguntas
% PREGUNTA 1: ¿Maria nacio en Resistencia? 
% PREGUNTA 2: ¿Maria nacio en Corrientes? 
% PREGUNTA 3: ¿Maria nacio en Argentina? (Definir reglas de provincia de Argentina)
% PREGUNTA 4: ¿Maria nacio en Paraguay? (Definir reglas de provincia de otro Paraguay)
% PREGUNTA 5: ¿Maria nacio en Uruguay? (Definir reglas de provincia de Uruguay)


% Main

:- initialization(main).
main :- 

write('Maria nacio en Argentina?'),
(
  verificar_argentina(argentina,chaco,resistencia,maria) -> 
  write('Yes')
  ;
  write('No')
  ),
  nl,
  
  write('En la ciudad de Resistencia?'),
(
  verificar_la_provincia(chaco,resistencia,maria) -> 
  write('Yes')
  ;
  write('No')
  ),
  nl,
 
write('En la ciudad de Corrientes?'),
(
  verificar_la_provincia(corrientes,goya,maria) -> 
  write('Yes')
  ;
  write('No')
  ),
  nl,
  
write('Maria nacio en Uruguay?'),
(
  verificar_uruguay(uruguay,colonia,colonia_del_sacramento,maria) -> 
  write('Yes')
  ;
  write('No')
  ),
  nl,
  
write('Maria nacio en Paraguay?'),
(
  verificar_paraguay(paraguay,departamento_central,asuncion,maria) -> 
  write('Yes')
  ;
  write('No')
  ),
  nl,
  
 halt(0).
