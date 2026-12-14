Выведите сотрудников, чья зарплата равна второй по величине зарплате в их отделе.

with df as (
    select e.first_name,
           e.last_name,
           d.department_name,
           e.salary,
           dense_rank()over(partition by d.department_id order by e.salary desc) as rnk
    from employees e join departments d on e.department_id=d.department_id

)
select first_name, last_name, department_name, salary
from df
where rnk=2