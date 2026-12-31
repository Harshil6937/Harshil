import { useActionState } from "react";

async function rate(prevState, formData) {
  const stars = Number(formData.get("stars"));
  if (stars < 1 || stars > 5) return { message: "Enter a number from 1 to 5" };
  return { message: `Thanks! You gave ${stars} stars.` };
}

export default function P3() {
  const [state, formAction, isPending] = useActionState(rate, {
    message: ""
  });

  return (
    <form action={formAction}>
      <input name="stars" type="number" />
      <button disabled={isPending}>Rate</button>
      <p>{state.message}</p>
    </form>
  );
}