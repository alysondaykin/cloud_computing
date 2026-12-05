# Student Performance Dashboard
## Cloud Application and Multi-Cloud Final Project

**Group Members:**
- Kennedy Nguyen
- Alyson Daykin

### 1. Project Overview

The Student Performance Dashboard is a web application developed using Python, Flask, HTML, CSS, and JavaScript. The application provides a visual overview of student academic performance through summary statistics, a student performance table, and interactive charts.

The purpose of this project is to demonstrate the development of a cloud-ready web application and the use of Infrastructure as Code (IaC) through Terraform across multiple cloud providers.

### 2. Application Features

The dashboard includes:

- **Total Students:** Displays the total number of students.
- **Average GPA:** Shows the average student GPA.
- **Completion Rate:** Displays the overall completion rate.
- **Student Performance Table:** Shows student names, courses, grades, and GPAs.
- **Grade Distribution Chart:** Uses a doughnut chart to display the distribution of student grades.
- **Course Performance Chart:** Uses a bar chart to compare average grades across courses.

 The dashboard currently uses sample data for demonstration purposes. The student names, GPA values, completion rate, and chart values are not connected to a live student database.

### 3. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Application programming |
| Flask | Web application framework |
| HTML | Page structure |
| CSS | Dashboard styling |
| JavaScript | Interactive charts |
| Chart.js | Data visualization |
| Terraform | Cloud infrastructure configuration |
| Microsoft Azure | Proposed application hosting |
| Amazon Web Services (AWS) | Multi-cloud infrastructure configuration |
| Google Cloud Platform (GCP) | Multi-cloud infrastructure configuration |

### 4. Project Structure

```text
StudentDashboadFinal/
├── app.py
├── requirements.txt
├── Procfile
├── README.md
├── templates/
│   └── index.html
├── static/
│   ├── style.css
│   └── charts.js
└── terraform/
    ├── azure/
    │   └── main.tf
    ├── aws/
    │   └── main.tf
    └── gcp/
        └── main.tf
```

### 5. Running the Application Locally

To run the application locally:

1. Install Python.
2. Install the required dependencies:

```bash
pip install -r requirements.txt
```

3. Start the Flask application:

```bash
python app.py
```

4. Open a browser and navigate to:

```text
http://127.0.0.1:5001
```

### 6. Multi-Cloud Terraform Configurations

This project includes Terraform configurations for three cloud providers.

**Microsoft Azure**

The Azure configuration uses Azure App Service to describe the infrastructure needed to host the Flask application using a Linux-based Python environment.

**Amazon Web Services (AWS)**

The AWS configuration uses Elastic Beanstalk to describe a Python application hosting environment. This configuration is provided as written infrastructure code and was not deployed.

**Google Cloud Platform (GCP)**

The GCP configuration uses Cloud Run to describe a container-based hosting environment. This configuration is provided as written infrastructure code and was not deployed.
The current configuration uses a sample Cloud Run container image as a placeholder. A container image containing the Student Performance Dashboard would need to be built and uploaded before deploying the actual application.

**Deployment Status**

All three Terraform configurations were formatted, initialized, and successfully validated using Terraform. However, no cloud resources were deployed. The configurations demonstrate how infrastructure could be created on each cloud platform. Additional deployment steps, such as configuring cloud credentials and preparing the application for hosting, would be required for a live deployment.

### 7. Azure Deployment Note

The Azure Terraform configuration was created, initialized, and successfully validated. An Azure deployment was attempted using the Azure for Students subscription. However, deployment was blocked because the subscription had an F1 App Service quota limit of 0 in the selected region.

The application was not successfully deployed to Azure. The Terraform configuration remains included in this project to demonstrate the Azure infrastructure setup.

### 8. Conclusion

This project demonstrates the development of a Flask-based web application, the use of interactive data visualizations, and the application of Infrastructure as Code through Terraform.

By creating configurations for Azure, AWS, and GCP, the project illustrates how the same application could be hosted using different cloud platforms.