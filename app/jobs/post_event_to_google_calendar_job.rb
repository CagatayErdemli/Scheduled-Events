
require "google/apis/calendar_v3"

class PostEventToGoogleCalendarJob < ApplicationJob
  queue_as :default

  def perform(scheduled_event)
    google_account = scheduled_event.google_account

    # Google Calendar servisini başlatıyoruz.
    calendar = Google::Apis::CalendarV3::CalendarService.new
    calendar.authorization = google_account.to_user_credentials # Modeldeki metodumuzu kullanıyoruz

    # Google Takvimine gönderilecek etkinlik nesnesini hazırlıyoruz.
    google_event = Google::Apis::CalendarV3::Event.new(
      summary: scheduled_event.title,
      description: scheduled_event.description,
      start: Google::Apis::CalendarV3::EventDateTime.new(
        date_time: scheduled_event.scheduled_at.to_datetime.rfc3f3339
      ),
      end: Google::Apis::CalendarV3::EventDateTime.new(
        date_time: (scheduled_event.scheduled_at + 1.hour).to_datetime.rfc3339
      )
    )

    # API isteğini gönderiyoruz.
    calendar.insert_event("primary", google_event)
  end
end
