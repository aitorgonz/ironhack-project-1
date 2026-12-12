output "bucket_name" {
  value = aws_s3_bucket.tfstate-bucket.id
}

output "lock_table" {
  value = aws_dynamodb_table.tflock.name
}