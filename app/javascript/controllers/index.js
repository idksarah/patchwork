// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import project_form_controller from "./project_form_controller"
eagerLoadControllersFrom("controllers", application)

application.register("project-form", project_form_controller)
