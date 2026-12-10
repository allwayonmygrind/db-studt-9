select * from panmae;
select * from product;
select * from gift;

select
	to_char(pm.p_date::date, 'yyyymmdd') 판매일자,
	pm.p_code 상품코드,
	pd.p_name 상품명,
	to_char(pd.p_price, '999,999,999') 상품가,
	pm.p_qty 구매수량,
	to_char(pm.p_total, '999,999,999') 총금액,
	pm.p_total * 100 적립포인트,
	case
		when Right(pm.p_date, 4) = '0101'then pm.p_total * 200 
		else pm.p_total * 100
	end "적립 2배 이벤트",
	gf.gname 사은품명, 
	gf.g_start 포인트start,
	gf.g_end 포인트end
from product pd, panmae pm , gift gf
where pm.p_code = pd.p_code
and (case 
		when Right(pm.p_date, 4) = '0101'then pm.p_total * 200 
		else pm.p_total * 100 
	end) between gf.g_start and gf.g_end
order by pm.p_Date;