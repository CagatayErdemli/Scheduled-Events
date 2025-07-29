# app/controllers/scheduled_events_controller.rb
require "google/apis/calendar_v3" # Google Calendar API'si kullanılacak

class ScheduledEventsController < ApplicationController
  before_action :require_user_logged_in! # Sadece giriş yapmış kullanıcılar erişebilir
  before_action :set_scheduled_event, only: [ :edit, :update, :destroy ]

  def index
    # Sadece o an giriş yapmış olan kullanıcının zamanladığı etkinlikleri listele.
    @scheduled_events = Current.user.scheduled_events
  end

  def new
    # View'daki formun çalışması için boş bir @scheduled_event nesnesi oluştur.
    @scheduled_event = ScheduledEvent.new
  end

  def create
    # Formdan gelen verilerle yeni bir etkinlik oluştur.
    @scheduled_event = Current.user.scheduled_events.new(scheduled_event_params)

    if @scheduled_event.save
      # Google Calendar'a arka planda job ile eklenmesi için iş kuyruğuna gönder.
      PostEventToGoogleCalendarJob.perform_later(@scheduled_event)

      redirect_to scheduled_events_path, notice: "Etkinlik başarıyla zamanlandı! Google Takviminize kısa süre içinde eklenecektir."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # @scheduled_event already set by before_action
  end

  def update
    if @scheduled_event.update(scheduled_event_params)
      redirect_to scheduled_events_path, notice: "Etkinlik başarıyla güncellendi."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @scheduled_event.destroy
    redirect_to scheduled_events_path, notice: "Etkinlik başarıyla silindi."
  end

  private

  def set_scheduled_event
    @scheduled_event = Current.user.scheduled_events.find(params[:id])
  end

  def scheduled_event_params
    # Sadece bu alanların formdan gelmesine izin ver.
    params.require(:scheduled_event).permit(:title, :description, :scheduled_at, :google_account_id)
  end
end
