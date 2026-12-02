Выведите сотрудников, чья зарплата
выше 75-го процентиля зарплат в их отделе.


with df as (
    select first_name, last_name, department_id, salary,
           row_number()over(partition by department_id order by salary) as rnk,
           count(*)over(partition by department_id) as cnt
    from employees
)
select df.first_name, df.last_name, d.department_name, df.salary
from df join departments d on df.department_id=d.department_id
where df.rnk>df.cnt*0.75

