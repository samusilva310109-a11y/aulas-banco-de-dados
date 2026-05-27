use db_filmes_20261_b;

select * from tbl_filme;

#Insert

#Insert único
insert into tbl_filme (
		nome,
        sinopse,
        capa,
        data_lancamento,
        duracao,
        valor,
        avaliacao
        )values(
			'O Rei da Internet',
            'Inspirado na vida de Daniel Nascimento, que ficou conhecido como “O Rei da Internet” é uma aventura dramática que conta como Daniel, interpretado aqui por João Guilherme, se destacou como um dos maiores hackers do Brasil. 
            Além de ter feito parte de uma organização criminosa que movimentou milhões de reais, ter vivido intensamente uma vida de ostentação e ter sido alvo de operação da Polícia Federal. Tudo isso antes de completar 17 anos.',
            'https://br.web.img2.acsta.net/c_310_420/img/52/e8/52e8eef82b8842cbc893bd8b2ff02907.jpg',
            '2024-03-12',
			'02:15',
            '66.6',
            '3.0'
        );

#Insert de multíplos valores

insert into tbl_filme (
		nome,
        sinopse,
        capa,
        data_lancamento,
        duracao,
        valor,
        avaliacao
        )values(
			'O Gênio do Crime',
            'O Gênio do Crime acompanha um grupo de amigos que passa a investigar
            um esquema de falsificação de figurinhas da Copa do Mundo em São Paulo. 
            Durante o evento, colecionar o álbum de figurinhas da competição é a maior febre no Colégio Tres Bandeiras.',
            'https://br.web.img2.acsta.net/c_310_420/img/0d/ef/0defa190b9015d78841fcc41da3b0453.png',
            '2026-05-14',
			'01:15',
            '10.0',
            '2.5'
        ),
        (
			'Jurassic Park - Parque dos Dinossauros',
            'Um parque construído por um milionário (Richard Attenborough) tem como habitantes dinossauros diversos, extintos a sessenta e cinco milhões de anos.',
            'https://br.web.img3.acsta.net/c_310_420/medias/nmedia/18/91/05/56/20369174.jpg',
            '1993-06-13',
			'02:02',
            '29.90',
            '5.0'        
        ),(
			'De Volta para o Futuro',
            'Um jovem (Michael J. Fox) aciona acidentalmente uma máquina do tempo construída por um cientista (Christopher Lloyd) em um Delorean, retornando aos anos 50.',
            'https://br.web.img3.acsta.net/c_310_420/medias/nmedia/18/90/95/62/20122008.jpg',
            '1985-12-25',
			'01:56',
            '29.90',
            '4.7'    
        );
        
#Update

update tbl_filme set nome = 'O Massacre de Nanquim' where id = 46;
update tbl_filme set capa = 'https://img/283438';

#Delete 
delete from tbl_filme where id = 42;

#Select

#Retorna todos os atributos de uma tabela
select * from tbl_filme;
select tbl_filme.* from tbl_filme;

#Retorna valores específicos da tabela 
select tbl_filme.nome, tbl_filme.sinopse, tbl_filme.data_lancamento from tbl_filme;
select nome, sinopse, data_lancamento from tbl_filme;

#Retorna uma determinada nomeclatura, podendo ser diferente do nome original ao usar 'as'
#AS -> alias -> permite alterar virtualmente o nome de colunas ou tabelas

select nome as nome_filme, sinopse as sinopse_filme, data_lancamento from tbl_filme;
select filme.nome , filme.sinops , tbl_filme as filme;

#Crescente 
select * from tbl_filme order by nome;
select * from tbl_filme order by nome, sinopse asc;

#Decrescente
select * from tbl_filme order by nome, sinopse desc;
select * from tbl_filme order by nome, sinopse desc, valor asc;

#Like
select * from tbl_filme where nome  = 'De'; 
select * from tbl_filme where nome  like 'De';#Retorna a igualdade (parecido com igual) 
select * from tbl_filme where nome  like 'De%'; #Pesquisa o filme que possui a palavra digitada no final do nome
select * from tbl_filme where nome  like '%De';#Pesquisa o filme que possui a palavra digitada no começo do nome
select * from tbl_filme where nome  like '%De%' order by nome asc;#É possível misturar os comandos em uma só linha

#Operadores lógicos
#AND
#OR
#NOT

#Ordem de processamento dos operadores lógicos
# 1º ()
# 2º NOT
# 3º AND
# 4º OR

select * from tbl_filme
	where nome like '%um%' or
		  sinopse like '%um%';
          
select nome, data_lancamento from tbl_filme
	where data_lancamento >= '1986-01-01' and 
    data_lancamento <= '2005-12-31';  
    
select * from tbl_filme
	where not nome = 'De volta para o futuro';
    
select * from tbl_filme
	where (duracao >= '2:00' or nome like 'F%') and data_lancamento >= '2026-01-01';
    
select * from tbl_filme
	where duracao >= '2:00' or nome like 'F%' and data_lancamento >= '2010-01-01';

#IN, NOT IN -> Permite encaminhar uma lista de opções, utilizar apenas para substituir o or
select * from tbl_filme where id not in (2,4,10,12,20,21,22);

select * from tbl_filme 
	where id = 2 or 
		  id = 4 or
          id = 10 or 
          id = 12 or 
          id = 20 or 
          id = 21 or
          id = 22;
          
#Comandos para trabalhar com String
#ucase() -> MAÍUSCULO
#lcase() -> minúsculo
#cincat() -> permite concatenar conteúdos
#substr() -> Permite limitar a quantidade de catacteres
select ucase(nome) as nome, sinopse, data_lancamento, duracao
	from tbl_filme;
    
select lcase(nome) as nome, sinopse, data_lancamento, duracao
	from tbl_filme;
    
select ucase(nome) as nome_titulo, lcase(nome) as nome_lista, sinopse, data_lancamento, duracao
	from tbl_filme;
    
select nome, length(nome) as qtde_nome , sinopse, data_lancamento, duracao from tbl_filme order by length(nome) desc;

select nome, concat('Nome: ',nome) as nome_formatado, concat('O filme ', nome, ' tem a sinopse: ', sinopse ) as filme_sinopse from tbl_filme;

select nome, concat(substr(sinopse,1,20), '...leia mais')as sinopse_formatada from tbl_filme;

#Trabalhando com valores (Cálculos matemáticos, etc)

select count(*) as quantidade_filmes from tbl_filme;

#Retorna a soma de valores de uma coluna
select sum(valor) as total from tbl_filme;

#round() -> limita e arredonda a qtde de casas decimais
#avg() -> retorna a média de valores
select concat('R$ ', round(avg(valor), 2)) as media from tbl_filme;

select nome, 
	concat('R$', valor) as valor,
    concat('R$ ', round(valor + (valor * 0.30), 2)) as valor_lucro
    from tbl_filme;