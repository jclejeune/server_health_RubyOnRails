class ServerMonitorsController < ApplicationController
  before_action :set_server_monitor, only: %i[ show edit update destroy ]

  # GET /server_monitors or /server_monitors.json
  def index
    @server_monitors = Current.user.server_monitors.order(:id)
  end

  # GET /server_monitors/1 or /server_monitors/1.json
  def show
  end

  # GET /server_monitors/new
  def new
    @server_monitor = Current.user.server_monitors.build
  end

  # GET /server_monitors/1/edit
  def edit
  end

  # POST /server_monitors or /server_monitors.json
  def create
    @server_monitor = Current.user.server_monitors.build(server_monitor_params)

    respond_to do |format|
      if @server_monitor.save
        format.html { redirect_to @server_monitor, notice: "Serveur ajouté avec succès." }
        format.json { render :show, status: :created, location: @server_monitor }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @server_monitor.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /server_monitors/1 or /server_monitors/1.json
  def update
    respond_to do |format|
      if @server_monitor.update(server_monitor_params)
        format.html { redirect_to @server_monitor, notice: "Serveur modifié avec succès.", status: :see_other }
        format.json { render :show, status: :ok, location: @server_monitor }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @server_monitor.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /server_monitors/1 or /server_monitors/1.json
  def destroy
    @server_monitor.destroy!

    respond_to do |format|
      format.html { redirect_to server_monitors_path, notice: "Serveur supprimé.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_server_monitor
    @server_monitor = Current.user.server_monitors.find(params.expect(:id))
  end

  def server_monitor_params
    params.expect(server_monitor: [ :url ])
  end
end
