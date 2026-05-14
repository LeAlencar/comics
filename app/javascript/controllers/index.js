import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)

import ImagePreviewController from "controllers/image_preview_controller"
application.register("image-preview", ImagePreviewController)
