Выведите сотрудников, чья зарплата выше средней по всем отделам, и их ранг по зарплате в компании.

with df_avg as (
    select avg(salary) as avg_salary
    from employees
)
select e.first_name, e.last_name, d.department_name, e.salary, rank()over(order by e.salary desc) as rnk
from employees e join departments d on e.department_id=d.department_id
where e.salary > (select avg_salary from df_avg)