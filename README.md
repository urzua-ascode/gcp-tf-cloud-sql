# GCP Terraform Lab: Cloud SQL

This project provisions a managed Cloud SQL instance (MySQL) handling databases and users.

## Resources Created

1.  **Cloud SQL Instance**: MySQL 8.0, `db-f1-micro` tier.
2.  **Database**: A sample database named `my-database`.
3.  **User**: An `admin` user with a password.

## Usage

1.  **Authenticate**:
    ```bash
    gcloud auth application-default login
    ```

2.  **Initialize**:
    ```bash
    terraform init
    ```

3.  **Plan**:
    ```bash
    terraform plan -var="project_id=YOUR_PROJECT_ID" -var="db_password=supersecret"
    ```

4.  **Apply**:
    ```bash
    terraform apply -var="project_id=YOUR_PROJECT_ID" -var="db_password=supersecret"
    ```

## Security Note

This lab opens the database to `0.0.0.0/0` for simplicity. **Do not use this configuration in production.**
