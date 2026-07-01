output "artifacts_bucket_name"            { value = aws_s3_bucket.artifacts.bucket }
output "artifacts_bucket_arn"             { value = aws_s3_bucket.artifacts.arn }
output "frontend_bucket_name"             { value = aws_s3_bucket.frontend.bucket }
output "frontend_bucket_arn"              { value = aws_s3_bucket.frontend.arn }
output "frontend_bucket_regional_domain"  { value = aws_s3_bucket.frontend.bucket_regional_domain_name }
