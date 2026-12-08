Выведите сотрудников, чья зарплата выше средней зарплаты их отдела за предыдущий год найма.


with df as (
    select e1.first_name, e1.last_name, e1.department_id, e1.hire_date, e1.salary, avg(e2.salary) as average_salary
    from employees e1 join employees e2 on
    e1.department_id=e2.department_id and
    date_trunc('year', e1.hire_date)-interval '1 year'=date_trunc('year', e2.hire_date)
    group by e1.first_name, e1.last_name, e1.department_id, e1.hire_date, e1.salary
)
select df.first_name, df.last_name, d.department_name, df.hire_date
from df join departments d on df.department_id=d.department_id
where df.salary>df.average_salary