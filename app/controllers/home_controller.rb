class HomeController < ApplicationController
  def index
    @users = User.select('users.id', 'users.email', 'COUNT(posts.id) as posts_count')
                 .left_joins(:posts)
                 .group('users.id')
                 .order('posts_count desc')

    render json: @users.map {|e| { id: e[:id], email: e[:email], posts_counts: e[:posts_count] } }
  end
end
