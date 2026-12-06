Выведите сотрудников, чья зарплата составляет менее 10% от общей суммы зарплат их отдела.

with df as (
    select department_id, sum(salary) as total_salary
    from employees
    group by department_id
)
select e.first_name, e.last_name, d.department_name, e.salary
from employees e join departments d on e.department_id=d.department_id
join df on df.department_id=e.department_id
where e.salary < 0.1*df.total_salary