defmodule Membership do
  defstruct [:type, :price]
end

defmodule Project1 do
  @moduledoc """
  Documentation for `Project1`.
  """
require Integer

  @doc """
  Hello world.

  ## Examples

      iex> Project1.hello()
      :world

  """
  use Application

  @b "5"

  def start(_type, _args) do
    Project1.main() # your code
    Supervisor.start_link([], strategy: :one_for_one)
  end

  def main do
    IO.puts("Hello world" <> UUID.uuid4())

    #testConstant()
    #testDates()
    #testTuples()
    #testListsAndInlineFunction()
    #testMaps()
    #testStructs()
    #testUserInput()
    #testLists()
    testUserInput2()

  end

  def testConstant do
    IO.puts("Constant b is " <> @b)
  end

  def testDates do
    time = Time.new!(16, 30, 0, 0)
    date = Date.new!(2025, 1, 1)
    dateTime = DateTime.new!(date, time, "Etc/UTC")
    IO.puts(dateTime.year)
    IO.inspect(dateTime)

    dateTimeEnd = DateTime.new!(Date.new!(2025, 9, 4), Time.new!(0,0,0,0), "Etc/UTC")
    timeLeft(DateTime.utc_now(), dateTimeEnd)
  end

  def timeLeft(dateTimeBegin, dateTimeEnd) do
    IO.puts("dateTimeBegin #{dateTimeBegin}\ndateTimeEnd #{dateTimeEnd}")
    time_till = DateTime.diff(dateTimeEnd, dateTimeBegin)
    IO.puts("time till in seconds: #{time_till}")

    days = div(time_till, 86400) # 1 day has 86400 seconds
    hours = div(rem(time_till, 86400), 3600) # 1 hour has 3600 seconds
    minutes = div(rem(time_till, 3600), 60) # 1 minute has 60 seconds
    seconds = rem(time_till, 60)

    IO.puts("Time until #{dateTimeEnd}: #{days} days, #{hours} hours, #{minutes} minutes, #{seconds} seconds")
  end

  def testTuples do
    memberships = {:bronze, :silver}
    #memberships = Tuple.append(memberships, :gold) - deprecated
    memberships = Tuple.insert_at(memberships, 2, :gold)
    size = tuple_size(memberships)
    IO.inspect(memberships)
    IO.puts("Size: #{size}")

    elem0 = elem(memberships, 0) # access element at position 0
    {value0, value1, value2} = memberships # another way of accessing the elements of the tuple
    IO.puts("elem0 is: #{elem0}, value0 is: #{value0}, value1 is: #{value1}, value2 is: #{value2}")
  end

  def testListsAndInlineFunction do
    users = [{"Caleb", :gold}, {"Peter", :silver}, {"John", :bronze}]
    Enum.each(users, fn {name, membership} -> IO.puts("#{name} has a #{membership} membership.") end)
  end

  def testLists do
      grades = [10, 15, 20]
      for n <- grades, do: IO.puts(n) # comprehension

      gradesNew = for n <- grades, do: n+5 # change initial list
      IO.inspect(gradesNew)

      gradesNew = gradesNew ++ [18] # append 18 to the list
      IO.inspect(gradesNew)

      gradesNew = [5 | gradesNew] # prepend (add to the first position)
      IO.inspect(gradesNew)

      gradesEven = for n <- gradesNew, Integer.is_even(n), do: n # filter even numbers
      IO.inspect(gradesEven)

      # convert text list to integer list
      list1 = ["1", "2", "3"]
      IO.inspect(list1)
      list2 = Enum.map(list1, &String.to_integer/1) # pass an existing function (String.to_integer) instead of anonymous function
      IO.inspect(list2)

      print_numbers(list2)
      avg = sum_and_average(list2)
      IO.inspect(avg)
    end

    def print_numbers(numbers) do
      numbers |> Enum.join("; ") |> IO.puts() # convert integer list to text separated by "; "  and print
    end

    def sum_and_average(numbers) do
      sum = Enum.sum(numbers)
      average = sum / Enum.count(numbers)
      {sum, average}
    end

  def testMaps do
    memberships = %{
      gold: :gold,
      silver: :silver,
      bronze: :bronze
    }
    IO.puts("Key Gold - Value is: #{memberships.gold}")

    membershipGold = memberships.gold
    IO.puts("Key Gold - Value is: #{memberships[membershipGold]}")
  end

  def testStructs do
    membership_gold = %Membership{type: :gold, price: 25}
    IO.puts("Memebrship type: #{membership_gold.type}, price: #{membership_gold.price}")

    memberships = [
      %Membership{type: :gold, price: 25},
      %Membership{type: :silver, price: 20},
      %Membership{type: :bronze, price: 15}
    ]

    Enum.each(memberships, fn %Membership{type: type, price: price} ->
      IO.puts("type: #{type}, price: #{price}")
    end)

  end

  def testUserInput do
      inputValue = IO.gets("Insert a number ") |> String.trim() |> Integer.parse() # after getting the input, trim it and convert it to integer afterwards
      IO.inspect(inputValue) # Integer.parse returns a tuple

      case inputValue do
        {number, ""} -> IO.puts("You only inserted the number #{number}")

        {number, _} -> IO.puts("There was a number there: #{number}")
        #IO.puts("inserted number: #{elem(inputValue, 0)}") - another way to print

        :error -> IO.puts("Something went wrong! You dind't insert a number")
      end

    end

    def testUserInput2 do
      numbers = IO.gets("Enter numbers separated by space ") |> String.trim()
      final_list = String.split(numbers, " ") |> Enum.map(&String.to_integer/1) # convert text list to integer list
      IO.inspect(final_list)
    end

end

#Project1.hello()
#IO.puts("Compile time! This is only executed when compiling")
