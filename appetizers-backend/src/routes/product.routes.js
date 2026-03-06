import { Router } from 'express'
import { addProduct, getAllProducts } from '../controllers/product.controller.js'

const productRouter = Router()

productRouter.get('/', getAllProducts)
productRouter.post('/', addProduct)

export default productRouter
