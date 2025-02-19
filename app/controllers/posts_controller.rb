class PostsController < ApplicationController

    def index 
        @posts = Post.all
    end

    def new
        @post = Post.new
    end

    def create
        @post = Post.new(post_params)
        if @post.save
            redirect_to posts_path, notice: "Post has been successfully created."
        else
            render :new
        end
    end

    def edit
        @post = Post.find(params[:id])
    end

    def update
        @post = Post.find(params[:id])
        if @post.update(post_params)
            redirect_to posts_path, notice: "Post has been successfully updated."
        else
            render :edit
        end
    end

    def search
        @posts = Post.where('title LIKE ? OR content LIKE ?', "%#{params[:input]}%", "%#{params[:input]}%")
        render :index
    end

    private
    
    def post_params
        params.require(:post).permit(:title, :content)
    end
end
