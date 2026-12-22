output "topic_id" {
  description = "Topic id."
  value       = google_pubsub_topic.this.id
}

output "subscription_id" {
  description = "Subscription id."
  value       = google_pubsub_subscription.pull.id
}
