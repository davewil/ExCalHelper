
# Usage
todays_date = DateTime.utc_now() |> DateTime.to_date()
month_start = Date.beginning_of_month(todays_date)
week_start = Date.beginning_of_week(month_start)

monday_1st_feb = ~D[2021-02-01]

IO.puts("Today's date: #{todays_date}")
IO.puts("Days in month: #{Date.days_in_month(todays_date)}")
IO.puts("Month starts on: #{Calendar.strftime(month_start, "%A")}")
IO.puts("Week starts on: #{week_start}")

calendar_days = CalendarHelper.generate_calendar_slice(todays_date)
IO.puts("\nCalendar (#{length(calendar_days)} days):")
calendar_days
|> Enum.map(&Calendar.strftime(&1, "%d %a %b"))
|> Enum.join("\n")
|> IO.puts()
