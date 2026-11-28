Найдите отделы, где минимальная зарплата
выше 20000, и выведите сотрудников с их рангом по зарплате.


with df_init as (
    select department_id
    from employees
    group by department_id
    having min(salary)>20000
)
select d.department_name, e.first_name, e.last_name, e.salary,
       rank()over(partition by d.department_id order by e.salary desc) as rnk
from employees e join departments d on e.department_id=d.department_id
join df_init df on df.department_id=e.department_id