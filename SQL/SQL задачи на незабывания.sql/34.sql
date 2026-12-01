Покажите сотрудников, чья зарплата ниже средней
зарплаты сотрудников, нанятых раньше, и выведите их отдел.


with df as (
    select e1.first_name, e1.last_name, e1.department_id, e1.salary, avg(e2.salary) as total_avg
    from employees e1 join employees e2 on e2.hire_date<e1.hire_date and e1.department_id=e2.department_id
    group by e1.first_name, e1.last_name, e1.department_id, e1.salary
)
select df.first_name, df.last_name, d.department_name, df.salary
from df join departments d on df.department_id=d.department_id
where df.salary<df.total_avg
