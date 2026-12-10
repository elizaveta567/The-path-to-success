Выведите сотрудников, чья зарплата равна минимальной зарплате их отдела, и укажите отдел.


with df as (
    select e.first_name, e.last_name, d.department_name, e.salary,
    min(e.salary) over(partition by d.department_id) as min_salary
    from employees e join departments d on e.department_id=d.department_id
)
select first_name, last_name, department_name, salary
from df
where salary=min_salary