use jogo;
/* Meu id 36 */

/* i. Listar jogadores ativos*/
Select id_usuario, nome_usuario
from usuarios
where status = 1
order by nome_usuario ASC;

/* ii.Contar jogadores por partida*/
select * from jogadores_partidas;

select id_partida, count(*) as total_jogadores
from jogadores_partidas
group by id_partida
order by id_partida;

/* iii. Partidas finalizadas */
select id_partida, nome_mapa, inicio_em, fim_em
from partidas
where status = 0
order by inicio_em DESC;

/* iv.itens lendários*/
select * from itens;

select id_item, nome_item, tipo_item
from itens
where raridade = 'lendario'
order by nome_item ASC;

/* v.Quedas não coletadas */
select q.id_queda_item, q.id_partida, q.id_item, q.caiu_em, i.nome_item
from quedas_itens q
left join itens i on i.id_item = q.id_item
where id_usuario_coletor is NULL
order by caiu_em;

/* vi. painel de partidas */
select
	p.id_partida,
    p.nome_mapa,
    p.status,
    count(j.id_usuario) as total_jogadores
from partidas as p
left join jogadores_partidas as j
	on j.id_partida = p.id_partida
group by
	p.id_partida,
    p.nome_mapa,
    p.status
order by
	p.id_partida;





