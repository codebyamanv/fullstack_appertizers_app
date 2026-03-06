import Product from '../models/product.model.js'
import asyncHandler from '../utils/asyncHandler.js'
import apiResponse from '../utils/apiResponse.js'

export const getAllProducts = asyncHandler(async (req, res) => {
    const products = await Product.find()
    return apiResponse.success(products).send(res)
})

export const addProduct = asyncHandler(async (req, res) => {
    const product = await Product.create(req.body)
    return apiResponse.success(product).send(res)
})
