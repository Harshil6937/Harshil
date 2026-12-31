import {useState} from "react"

export default function P1()
{
    const[guests,setGuests] = useState([]);

    function abc(formData)
    {
        const name=formData.get("name");
        const going=formData.get("going")==="yes";

        setGuests((g)=>[...g,{name,going}]);
    }

    return(
        <form action={abc}>
            <input name='name' placeholder="Your Name" required/>

            <select name='going'>
                <option value="yes">Yes I Will come</option>
                <option value="no">Sorry I cannot</option>
            </select>

            <button>Send</button>

            <ul>
                {guests.map((g,i)=>(
                    <li key={i}>{g.name}:{g.going?"Coming":"Not Coming"}</li>
                ))}
            </ul>
        </form>
    )
}