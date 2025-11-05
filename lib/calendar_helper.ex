defmodule CalendarHelper do
  defp days_in_week, do: 7

  def calculate_display_days(day_of_week, days_in_month) do
    case {day_of_week, days_in_month} do
      {1, 28} -> days_in_week() * 4  # February with 28 days starting on Monday fits perfectly into 4 weeks, with no extra days spilling into a fifth week
      {_, 28} -> days_in_week() * 5  # February with 28 days starting on any day except Monday; requires 5 weeks to display all days
      {day, _} when day in 6..7 -> days_in_week() * 6  # Month starting on Friday (6) or Saturday (7) may require 6 weeks to display all days, as the last days of the month can spill into a sixth week.
      _ -> days_in_week() * 5  # Standard 5-week display
    end
  end

  def generate_calendar_slice(date) do
    month_start = Date.beginning_of_month(date)
    week_start = Date.beginning_of_week(month_start)
    day_of_week = Date.day_of_week(month_start)
    days_in_month = Date.days_in_month(date)

    days_to_display = calculate_display_days(day_of_week, days_in_month)

    week_start
    |> Stream.iterate(&Date.shift(&1, day: 1))
    |> Enum.take(days_to_display)
  end
end
