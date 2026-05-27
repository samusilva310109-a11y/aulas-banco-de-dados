use db_filmes_20261_b;

#RELACIONAMENTO ENTRE TABELAS
select * from tbl_filme;
select * from tbl_classificacao;

#Exemplo de como relacionar tabelas no SELECT para unir atributos

#INNER JOIN - retorna todos os filmes que somente estão  relacionados com a classificação
select tbl_filme.nome, tbl_filme.sinopse, tbl_filme.duracao, #Selecina todos os atributos que serão retornados
		tbl_classificacao.classificacao as sigla_classificacao
from 	tbl_filme #Da tabela que será tirada
			inner join tbl_classificacao #Ligação entre tbl_filme e tbl_classificacao
					#onde  id da classificação  vai para o atributo id_classificação da tbl_filme
					on tbl_classificacao.id = tbl_filme.id_classificacao;
						#Primária 	      ->		Estrangeira
                        
#LEFT JOIN - retorna todos os filmes que estão relacionados com a classificação e também os filmes que não foram relacionados

select tbl_filme.nome, tbl_filme.sinopse, tbl_filme.duracao, #Selecina todos os atributos que serão retornados
		tbl_classificacao.classificacao as sigla_classificacao
from 	tbl_filme #Da tabela que será tirada
			left join tbl_classificacao #Ligação entre tbl_filme e tbl_classificacao
					#onde  id da classificação  vai para o atributo id_classificação da tbl_filme
					on tbl_classificacao.id = tbl_filme.id_classificacao;
						#Primária 	      ->		Estrangeira
                        
#RIGHT JOIN - retorna todos os filmes que estão relacionados com a classificação e também as classificações que não estão relacionadas com filme

select tbl_filme.nome, tbl_filme.sinopse, tbl_filme.duracao, #Selecina todos os atributos que serão retornados
		tbl_classificacao.classificacao as sigla_classificacao
from 	tbl_filme #Da tabela que será tirada
			right join tbl_classificacao #Ligação entre tbl_filme e tbl_classificacao
					#onde  id da classificação  vai para o atributo id_classificação da tbl_filme
					on tbl_classificacao.id = tbl_filme.id_classificacao;
						#Primária 	      ->		Estrangeira

