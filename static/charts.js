
document.addEventListener('DOMContentLoaded', function () {

    if (typeof Chart === 'undefined') {
        console.error("Chart.js did not load!");
        return;
    }

    // Grade Distribution Chart
    const gradeCtx = document.getElementById('gradeChart');

    new Chart(gradeCtx, {
        type: 'doughnut',
        data: {
            labels: ['A', 'B', 'C', 'D', 'F'],
            datasets: [{
                data: [35, 40, 25, 12, 8],
                backgroundColor: [
                    '#243b64',
                    '#5279ad',
                    '#8ba8d1',
                    '#b8c9e0',
                    '#dce4ef'
                ]
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false
        }
    });

    // Course Performance Chart
    const courseCtx = document.getElementById('courseChart');

    new Chart(courseCtx, {
        type: 'bar',
        data: {
            labels: [
                'Data Science',
                'Statistics',
                'Computer Science',
                'Mathematics'
            ],
            datasets: [{
                label: 'Average Grade (%)',
                data: [88, 82, 91, 85],
                backgroundColor: '#5279ad',
                borderRadius: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: {
                    beginAtZero: true,
                    max: 100
                }
            }
        }
    });

});
