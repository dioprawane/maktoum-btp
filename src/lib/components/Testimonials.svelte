<script lang="ts">
	const testimonials = [
		{
			name: 'Ibrahima Diop',
			role: 'Directeur, Groupe Horizon — Thiès',
			text: 'MAKTOUM-BTP a réalisé notre nouveau siège social avec un professionnalisme exemplaire. Les délais ont été respectés et la qualité des finitions est au-delà de nos attentes. Un partenaire fiable pour les grands projets.',
			rating: 5,
			initials: 'ID',
			color: 'bg-accent/10 text-accent'
		},
		{
			name: 'Aminata Niang',
			role: 'Propriétaire Villa — Saly',
			text: 'Une équipe à l\'écoute, réactive et force de proposition. De ma première visite au chantier jusqu\'à la remise des clés, MAKTOUM-BTP a transformé mon rêve en réalité tout en respectant mon budget. Je recommande vivement.',
			rating: 5,
			initials: 'AN',
			color: 'bg-blue-100 text-blue-600'
		},
		{
			name: 'Ousmane Sy',
			role: 'Promoteur Immobilier — Dakar',
			text: 'Un partenaire fiable pour nos gros projets. Leur rigueur technique et leur capacité à gérer les imprévus sur chantier font de MAKTOUM-BTP un acteur incontournable du BTP au Sénégal.',
			rating: 5,
			initials: 'OS',
			color: 'bg-green-100 text-green-600'
		},
		{
			name: 'Fatou Sarr',
			role: 'Directrice Hôtel — Mbour',
			text: 'Nous avons confié la rénovation complète de notre hôtel à MAKTOUM-BTP. Le résultat est spectaculaire : des chambres modernes, des finitions impeccables et un respect total du planning. Nos clients sont ravis.',
			rating: 5,
			initials: 'FS',
			color: 'bg-purple-100 text-purple-600'
		},
		{
			name: 'Mamadou Ba',
			role: 'Architecte — Dakar',
			text: 'En tant qu\'architecte, je suis très exigeant sur la qualité d\'exécution. MAKTOUM-BTP a su traduire mes plans avec une précision remarquable. Leur maîtrise technique et leur sérieux en font un partenaire de choix.',
			rating: 5,
			initials: 'MB',
			color: 'bg-rose-100 text-rose-600'
		},
		{
			name: 'Aïssatou Diallo',
			role: 'Propriétaire Résidence — Thiès',
			text: 'La construction de notre résidence familiale a été une expérience formidable grâce à MAKTOUM-BTP. Leur équipe a été disponible, transparente sur les coûts et d\'une grande qualité humaine. Merci pour tout.',
			rating: 5,
			initials: 'AD',
			color: 'bg-teal-100 text-teal-600'
		},
		{
			name: 'Cheikh Ndoye',
			role: 'Gérant Entreprise — Diamniadio',
			text: 'MAKTOUM-BTP a construit nos locaux commerciaux à Diamniadio dans les délais et le budget prévus. L\'équipe est professionnelle, organisée et toujours joignable. Un vrai plaisir de travailler avec eux.',
			rating: 5,
			initials: 'CN',
			color: 'bg-amber-100 text-amber-600'
		},
		{
			name: 'Mariama Faye',
			role: 'Pharmacienne — Kaolack',
			text: 'Pour la construction de ma pharmacie, j\'ai fait appel à MAKTOUM-BTP sur recommandation. Je ne regrette pas : travail soigné, respect des normes et excellent rapport qualité-prix. Je les recommande sans hésiter.',
			rating: 5,
			initials: 'MF',
			color: 'bg-indigo-100 text-indigo-600'
		}
	];

	let currentIndex = $state(0);
	const visibleCount = 3;
	const maxIndex = testimonials.length - visibleCount;

	function next() {
		if (currentIndex < maxIndex) currentIndex++;
	}

	function prev() {
		if (currentIndex > 0) currentIndex--;
	}

	let canPrev = $derived(currentIndex > 0);
	let canNext = $derived(currentIndex < maxIndex);
</script>

<section class="section-padding bg-white">
	<div class="mx-auto max-w-7xl px-6">
		<!-- En-tête -->
		<div class="mx-auto mb-16 max-w-2xl text-center">
			<h2 class="mb-4 text-3xl font-black text-dark md:text-4xl">
				Ils nous font confiance
			</h2>
			<p class="text-lg text-neutral-500">
				La satisfaction de nos clients est notre meilleure publicité.
				Découvrez leurs retours d'expérience.
			</p>
		</div>

		<!-- Carousel témoignages -->
		<div class="relative">
			<!-- Bouton Précédent -->
			<button
				type="button"
				onclick={prev}
				disabled={!canPrev}
				class="absolute -left-4 top-1/2 z-10 -translate-y-1/2 rounded-full border border-neutral-200 bg-white p-3 shadow-lg transition-all hover:bg-accent hover:text-white hover:border-accent disabled:opacity-30 disabled:cursor-not-allowed disabled:hover:bg-white disabled:hover:text-neutral-400 disabled:hover:border-neutral-200 md:-left-6"
				aria-label="Témoignage précédent"
			>
				<svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
					<path stroke-linecap="round" stroke-linejoin="round" d="M15.75 19.5L8.25 12l7.5-7.5" />
				</svg>
			</button>

			<!-- Bouton Suivant -->
			<button
				type="button"
				onclick={next}
				disabled={!canNext}
				class="absolute -right-4 top-1/2 z-10 -translate-y-1/2 rounded-full border border-neutral-200 bg-white p-3 shadow-lg transition-all hover:bg-accent hover:text-white hover:border-accent disabled:opacity-30 disabled:cursor-not-allowed disabled:hover:bg-white disabled:hover:text-neutral-400 disabled:hover:border-neutral-200 md:-right-6"
				aria-label="Témoignage suivant"
			>
				<svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
					<path stroke-linecap="round" stroke-linejoin="round" d="M8.25 4.5l7.5 7.5-7.5 7.5" />
				</svg>
			</button>

			<!-- Conteneur overflow -->
			<div class="overflow-hidden">
				<div
					class="flex transition-transform duration-500 ease-in-out"
					style="transform: translateX(-{currentIndex * (100 / visibleCount)}%)"
				>
					{#each testimonials as testimonial}
						<div class="w-1/3 flex-shrink-0 px-4 max-lg:w-1/2 max-md:w-full">
							<div class="h-full rounded-2xl border border-neutral-100 bg-white p-8 shadow-sm transition-all hover:shadow-lg">
								<!-- Étoiles -->
								<div class="mb-4 flex gap-1">
									{#each Array(testimonial.rating) as _}
										<svg class="h-5 w-5 text-amber-400" fill="currentColor" viewBox="0 0 20 20">
											<path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
										</svg>
									{/each}
								</div>

								<!-- Texte -->
								<p class="mb-6 text-sm leading-relaxed text-neutral-600">
									"{testimonial.text}"
								</p>

								<!-- Auteur -->
								<div class="flex items-center gap-3">
									<div class="flex h-10 w-10 items-center justify-center rounded-full {testimonial.color} text-sm font-bold">
										{testimonial.initials}
									</div>
									<div>
										<p class="text-sm font-bold text-dark">{testimonial.name}</p>
										<p class="text-xs text-neutral-500">{testimonial.role}</p>
									</div>
								</div>
							</div>
						</div>
					{/each}
				</div>
			</div>

			<!-- Indicateurs de position -->
			<div class="mt-8 flex items-center justify-center gap-2">
				{#each Array(maxIndex + 1) as _, i}
					<button
						type="button"
						onclick={() => currentIndex = i}
						class="h-2 rounded-full transition-all duration-300 {i === currentIndex ? 'w-8 bg-accent' : 'w-2 bg-neutral-300 hover:bg-neutral-400'}"
						aria-label="Aller au groupe {i + 1}"
					></button>
				{/each}
			</div>
		</div>
	</div>
</section>
