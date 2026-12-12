Выведите сотрудников, чья зарплата выше средней зарплаты сотрудников с более поздней датой найма в том же отделе.

with df as (
    select e1.first_name, e1.last_name, e1.department_id, e1.salary, avg(e2.salary) as avg_emp
    from employees e1 join employees e2 on e1.department_id=e2.department_id
    and e1.hire_date<e2.hire_date
    group by e1.first_name, e1.last_name, e1.department_id, e1.salary
)
select df.first_name, df.last_name, d.department_name, df.salary
from df join departments d on df.department_id=d.department_id
where df.salary>df.avg_emp