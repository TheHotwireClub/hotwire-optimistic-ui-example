class PhotosController < ApplicationController
  before_action :set_photo, only: %i[ show edit update destroy ]

  # GET /photos
  def index
    @photos = Photo.all
  end

  # GET /photos/1
  def show
  end

  # GET /photos/new
  def new
    @photo = Photo.new
  end

  # GET /photos/1/edit
  def edit
  end

  # POST /photos
  def create
    @photo = Photo.new(photo_params)

    if @photo.save
      redirect_to @photo, notice: "Photo was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /photos/1
  def update
    # simulate slow response
    sleep 0.5

    if ENV["DEMO_FAILURE"]
      # Assign attributes manually
      @photo.assign_attributes(photo_params)

      # Use save with the custom validation context
      if @photo.save(context: :demo_failure)
      else
        flash[:alert] = "Your changes could not be saved."
      end
    else
      if @photo.update(photo_params)
      else
        flash[:alert] = "Your changes could not be saved."
      end
    end
  end

  # DELETE /photos/1
  def destroy
    @photo.destroy!
    redirect_to photos_path, notice: "Photo was successfully destroyed.", status: :see_other
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_photo
    @photo = Photo.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def photo_params
    params.expect(photo: [ :url, :author, :width, :height, :favorite ])
  end
end
