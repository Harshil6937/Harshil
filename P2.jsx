import {useState} from "react";
import { useFormStatus } from "react-dom";

function PlaceorderButton()
{
    const {pending}=useFormStatus();
    return <button disabled={pending}>{pending?"Placing Order....":"Place Order"}</button>
}

export default function P2()
{
    const [orders,setOrders] = useState([]);

    async function placeorder(formData)
    {
        await new Promise((resolve)=>setTimeout(resolve,2000));
        setOrders((o)=>[...o,{item:formData.get("item"),qty:formData.get("qty")}]);
    }
    
    return(
        <form action={placeorder}>
            <select name="item">
                <option>Masala Dhosa</option>
                <option>Maggie</option>
                <option>Puri Shak Gathiya</option>
                <option>Rajwadi Chaaa</option>
            </select>
            <input name="qty" type="number" defaultValue="1" min="1"/>
            <PlaceorderButton/>

            <ul>
                {orders.map((o,i)=>
                <li key={i}>{o.qty} x {o.item}</li>)}
            </ul>
        </form>
    );
}