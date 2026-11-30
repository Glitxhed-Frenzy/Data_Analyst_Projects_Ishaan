WITH project_status AS(
	SELECT
		project_id,
		project_name,
		project_budget,	
	    'upcoming' AS status
	FROM upcoming_projects
	UNION
	SELECT
		project_id,
		project_name,
		project_budget,
		'completed' AS status
	FROM completed_projects
)


SELECT 
	e.employee_id,
	e.first_name,
	e.last_name,
	e.job_title,
	e.salary,
	d.department_id,
	pa.project_id,
	ps.project_name,
	ps.status
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN project_assignments pa
ON pa.employee_id = e.employee_id
JOIN project_status ps
ON ps.project_id = pa.project_id