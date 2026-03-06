import { Schema, model } from 'mongoose'

const productSchema = new Schema(
    {
        description: String,
        price: Number,
        imageURL: String,
        protein: Number,
        calories: Number,
        carbs: Number,
        name: String,
    },
    { timestamps: true },
)

const Product = model('Product', productSchema)
export default Product
