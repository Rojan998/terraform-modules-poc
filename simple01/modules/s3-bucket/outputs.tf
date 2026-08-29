output "bucket_id" {
  description = "Name of the bucket"
  value       = aws_s3_bucket.s3_bucket.id
}

output "bucket_arn" {
  description = "ARN of the bucket"
  value       = aws_s3_bucket.s3_bucket.arn
}

output "bucket_regional_domain_name" {
  description = "Regional domain name, useful for CloudFront origins"
  value       = aws_s3_bucket.s3_bucket.bucket_regional_domain_name
}
