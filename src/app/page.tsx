import Link from "next/link";

import { auth } from "~/server/auth";
import { api } from "~/trpc/server";

export default async function Home() {
  <>
    <h1>Hello world </h1>
  </>;
}
