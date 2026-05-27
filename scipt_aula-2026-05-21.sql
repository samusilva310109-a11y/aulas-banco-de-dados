use db_filmes_20261_b;
		
        #current date - retorna a data atual do servidor
select curdate() as data_atual;
select current_date() as data_atual;

		#current time - retorna a hora atual do servidor
select curtime() as hora_atula;
select current_time() as hora_atual;

		#retorna a data e hora atual do servidor
select current_timestamp() as data_hora_atual;

#Funções para retornar Hora, Minuto, Segundo
select hour(curtime()) as hora;
select minute(curtime()) as minuto;
select second(curtime()) as segundo;

#Função para formatar a hora
							#Retorna a hora 00...23
select time_format(curtime(), '%H') as hora_formatada;
							#Retorna a hora 00...12
select time_format(curtime(), '%h') as hora_formatada;

#Retorna o minuto
select time_format(curtime(), '%i') as hora_formatada;

#Retorna o segundo formatado
select time_format(curtime(), '%s') as hora_formatada;

select time_format(curtime(), '%hh:%im:%ss') as hora_formatada;

#Retorna a hora com AM ou PM
select time_format(curtime(), '%r') as hora_formatada;

#Retorna somente o AM ou PM sem a hora
select time_format(curtime(), '%p') as hora_formatada;

#Retorna a soma de dois horários
select addtime(curtime(), '03:30:00') as soma_hora;

#Formatação para data

#Retorna o dia referente a data em formato numeral
select date_format(curdate(), '%d') as data_formatada;

#Retorna o dia referente a data em formato ordinal
select date_format(curdate(), '%D') as data_formatada;

#Retorna o dia partindo o dia de 0 a 31
select date_format(curdate(), '%e') as data_formatada;

#Retorna o mês referente a data em formato numeral
select date_format(curdate(), '%m') as data_formatada;
#Retorna o mês referente a data em formato por extenso (completo)
select date_format(curdate(), '%M') as data_formatada;
#Retorna o ano referente a data em formato por extenso (abreviado)
select date_format(curdate(), '%b') as data_formatada;

#Retorna o ano referente a data em formato 00
select date_format(curdate(), '%y') as data_formatada;
#Retorna o ano referente a data em formato 0000
select date_format(curdate(), '%Y') as data_formatada;


#Retorna o dia da semana em formato numeral (0=domingo, 1=segunda...)
select date_format(curdate(), '%w') as data_formatada;
#Retorna o dia da semana em formato por extenso
select date_format(curdate(), '%W') as data_formatada;

#Retorna o número da semana referente ao ano corrente, sendo de 0 a 53
select date_format(curdate(), '%U') as data_formatada;

#Formatação para converter padrão universal para brasileiro
select date_format(curdate(), '%d/%m/%Y') as data_brasil;

#Funções para retornar somente o dia ou mês ou ano
select day(curdate()) as dia;
select month(curdate()) as mes;
select year(curdate()) as ano;

#Função que retorna somente a data de um atributo date_time
select date(current_timestamp()) as data;
#Retorna somente a hora de um atributo date_time
select time(current_timestamp()) as hora;

#Calcula a diferença de datas
select datediff(curdate(), '2009-01-31') as diferenca_em_dias;
select year(curdate()) - year('2009-01-31') as idade;

#Calcula a diferença de horas
select timediff(curtime(), '10:30') as diferenca_horas;

select hour(timediff(curtime(), '10:00')) as diferenca_horas,
		concat('R$ ',(hour(timediff(curtime(), '10:00'))) * 10) as valor;
