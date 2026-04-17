class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  
  # Url: GET /posts
  def index
    @posts = Post.all
  end

  # Url: GET /posts/:id
  def show
    @post = Post.find(params[:id])
  end

  # Url: GET /posts/new
  # generate empty new post and redirect to new post form
  def new
    @post = Post.new
  end

  # Url: POST /posts
  # create new post with the data sent from the form and save it to database
  def create
    @post = Post.new(title: params[:post][:title], content: params[:post][:content]);
    if @post.save # validation passed, save to database and redirect to show page view by passing the created post
      redirect_to @post, notice: "Post was successfully created."
    else # validation failed, re-render the form with error messages by calling the new function again
      render :new, status: :unprocessable_entity
    end
  end

  # Url: GET /posts/:id/edit
  # find the post to be edited and redirect to edit form view by passing the found post
  def edit
  end

  # Url: PATCH /posts/:id
  def update
    if @post.update(title: params[:post][:title], content: params[:post][:content]) 
      redirect_to @post, notice: "Post was successfully updated."
    else 
      render :edit, status: :unprocessable_entity
    end
  end

  # Url: DELETE /posts/:id
  def destroy
    @post.destroy
    redirect_to posts_url, notice: "Post was successfully destroyed."
  end

  # find the post by id before edit, update and destroy actions
  def set_post
    @post = Post.find(params[:id])
  end
end
