const F = new URL("../../../supabase/functions", import.meta.url).pathname;
const { namesOutlet } = await import(`${F}/_shared/rewrite_checks.ts`);
for (const [t, o] of [["Tout le monde parle de ce match.", "Le Monde"], ["L'équipe a gagné hier soir.", "L'Équipe"], ["L’équipe a gagné.", "L'Équipe"], ["Le point important est simple.", "Le Point"], ["Il a attendu 20 minutes.", "20 Minutes"], ["Le pays fête sa libération.", "Libération"]]) {
  console.log(JSON.stringify(t), "outlet", JSON.stringify(o), "=>", namesOutlet(t, o));
}
