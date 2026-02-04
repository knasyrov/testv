# gem install rest-client

require 'rest-client'

BASE_URL = 'http://localhost:3000'

def auth(email, password)
  auth_url = [BASE_URL, '/auth/login'].join('/')
  login_data = {
    email: email,
    password: password
  }
  begin
    rsp = RestClient.post(auth_url, { auth: login_data })
    puts JSON.parse(rsp).inspect
  rescue RestClient::ExceptionWithResponse => err
    case err.http_code
    when 301, 302, 307
      puts err.response.follow_redirection
    when 401
      puts "Unauthorized"
    else
      raise
    end
  end
end

login('admin@example.com', 'changeme2')
login('admin@example.com', 'changeme')