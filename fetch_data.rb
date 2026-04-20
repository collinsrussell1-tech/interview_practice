require 'net/http'
require 'json'

def fetch_users
  url = URI("https://jsonplaceholder.typicode.com/users")
  response = Net::HTTP.get(url)
  users = JSON.parse(response)

  users.each do |user|
   if user["email"].end_with?(".net")
    puts "Name: #{user["name"]}, Email: #{user["email"]}"
   end
  end
end

fetch_users