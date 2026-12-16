Выведите сотрудников, нанятых в тот же месяц, что и самый первый сотрудник их отдела.


with df as (
    select department_id, min(hire_date) as first_emp
    from employees
    group by department_id
)
select d.department_name, e.first_name, e.last_name, e.hire_date
from employees e join departments d on e.department_id=d.department_id
join df on e.department_id=df.department_id and date_trunc('month', e.hire_date)=date_trunc('month',df.first_emp)
