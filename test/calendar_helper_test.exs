defmodule CalendarHelperTest do
  use ExUnit.Case
  alias CalendarHelper

  describe "calculate_display_days/2" do
    test "February starting on Monday (28 days)" do
      assert CalendarHelper.calculate_display_days(1, 28) == 28
    end

    test "Leap year February (29 days)" do
      assert CalendarHelper.calculate_display_days(4, 29) == 35
    end

    test "Month starting on Monday (30 days) - minimum padding" do
      assert CalendarHelper.calculate_display_days(1, 30) == 35
    end

    test "Month starting on Monday (31 days) - minimum padding" do
      assert CalendarHelper.calculate_display_days(1, 31) == 35
    end

    test "Month starting on Friday (31 days) - exactly 5 weeks" do
      assert CalendarHelper.calculate_display_days(5, 31) == 35
    end

    test "Month starting on Saturday (31 days)" do
      assert CalendarHelper.calculate_display_days(6, 31) == 42
    end

    test "Month starting on Sunday (30 days) - maximum padding" do
      assert CalendarHelper.calculate_display_days(7, 30) == 42
    end

    test "Month starting on Sunday (31 days) - maximum padding" do
      assert CalendarHelper.calculate_display_days(7, 31) == 42
    end
  end

  describe "generate_calendar_slice/1" do
    test "generates correct number of days for February starting on Monday" do
      date = ~D[2021-02-15]
      slice = CalendarHelper.generate_calendar_slice(date)
      assert length(slice) == 28
      assert Enum.all?(slice, fn d -> d >= ~D[2021-02-01] and d <= ~D[2021-02-28] end)
    end

    test "generates correct number of days for February starting not starting on a Monday" do
      date = ~D[2025-02-15]
      slice = CalendarHelper.generate_calendar_slice(date)
      assert length(slice) == 35
      # Check that all days of February are in the slice
      february_days = Enum.filter(slice, fn d -> d.month == 2 and d.year == 2025 end)
      assert length(february_days) == 28
    end

    test "leap year February (29 days) includes all days" do
      date = ~D[2024-02-15]
      slice = CalendarHelper.generate_calendar_slice(date)
      assert length(slice) == 35
      february_days = Enum.filter(slice, fn d -> d.month == 2 and d.year == 2024 end)
      assert length(february_days) == 29
    end

    test "month starting on Monday (30 days) - minimal padding" do
      date = ~D[2024-04-15]
      slice = CalendarHelper.generate_calendar_slice(date)
      assert length(slice) == 35
      # First day should be Monday (the 1st of the month)
      assert hd(slice) == ~D[2024-04-01]
      april_days = Enum.filter(slice, fn d -> d.month == 4 and d.year == 2024 end)
      assert length(april_days) == 30
    end

    test "month starting on Sunday (31 days) - maximum padding" do
      date = ~D[2024-12-15]
      slice = CalendarHelper.generate_calendar_slice(date)
      assert length(slice) == 42
      # First day should be Monday (6 days before Dec 1)
      assert hd(slice) == ~D[2024-11-25]
      december_days = Enum.filter(slice, fn d -> d.month == 12 and d.year == 2024 end)
      assert length(december_days) == 31
    end

    test "month starting on Friday (31 days) - exactly 5 weeks" do
      date = ~D[2025-08-15]
      slice = CalendarHelper.generate_calendar_slice(date)
      assert length(slice) == 35
      august_days = Enum.filter(slice, fn d -> d.month == 8 and d.year == 2025 end)
      assert length(august_days) == 31
    end
  end
end
