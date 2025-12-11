# Azure Terraform Lab: Storage Account

This project manages Azure Storage Accounts.

## Resources Created

1.  **Storage Account**: LRS replication.
2.  **Blob Container**: Named `public-files` with blob access.
3.  **File Share**: 50 GB quota.

## Usage

1.  **Login**:
    ```bash
    az login
    ```

2.  **Initialize**:
    ```bash
    terraform init
    ```

3.  **Plan**:
    ```bash
    terraform plan
    ```

4.  **Apply**:
    ```bash
    terraform apply
    ```
