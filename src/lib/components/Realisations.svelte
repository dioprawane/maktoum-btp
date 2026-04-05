<script lang="ts">
	const projects = [
		{
			slug: 'villa-alizes',
			title: 'Villa Contemporaine Les Alizés',
			category: 'Résidentiel',
			tag: 'Construction',
			duration: 'Construction intégrale • 12 mois',
			color: 'bg-accent',
			image: '/images/projects/villa-alizes.jpg'
		},
		{
			slug: 'residence-teranga',
			title: 'Résidence Téranga',
			category: 'Résidentiel',
			tag: 'Résidentiel',
			duration: 'Complexe 24 appartements • 18 mois',
			color: 'bg-blue-600',
			image: '/images/projects/residence-teranga.jpg'
		},
		{
			slug: 'siege-horizon',
			title: 'Siège Social Horizon',
			category: 'Commercial',
			tag: 'Tertiaire',
			duration: 'Bureaux & espaces commerciaux • 14 mois',
			color: 'bg-green-600',
			image: '/images/projects/siege-horizon.jpg'
		}
	];
</script>

<section id="realisations" class="section-padding-lg bg-dark">
	<div class="mx-auto max-w-7xl px-6">
		<!-- En-tête -->
		<div class="mb-12 flex flex-wrap items-end justify-between gap-4">
			<div>
				<span class="mb-3 inline-flex items-center gap-2 rounded-full bg-white/10 px-4 py-1.5 text-sm font-semibold text-accent">
					<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 12.75V12A2.25 2.25 0 014.5 9.75h15A2.25 2.25 0 0121.75 12v.75m-8.69-6.44l-2.12-2.12a1.5 1.5 0 00-1.061-.44H4.5A2.25 2.25 0 002.25 6v12a2.25 2.25 0 002.25 2.25h15A2.25 2.25 0 0021.75 18V9a2.25 2.25 0 00-2.25-2.25h-5.379a1.5 1.5 0 01-1.06-.44z" /></svg>
					Portfolio
				</span>
				<h2 class="text-3xl font-black text-white md:text-4xl">
					Nos Réalisations Récentes
				</h2>
				<p class="mt-3 max-w-lg text-neutral-400">
					Découvrez la qualité de nos interventions à travers une sélection de nos
					projets les plus récents à Dakar et au Sénégal.
				</p>
			</div>
			<a
				href="/realisations"
				class="rounded-full border border-white/20 px-6 py-2.5 text-sm font-semibold text-white transition-all hover:bg-white hover:text-dark"
			>
				Voir tous les projets
			</a>
		</div>

		<!-- Grille projets -->
		<div class="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
			{#each projects as project}
				<a href="/realisations#{project.slug}" class="group overflow-hidden rounded-2xl bg-dark-light transition-all hover:shadow-2xl">
					<!-- Image projet -->
					<div class="relative aspect-[4/3] overflow-hidden">
						<img
							src={project.image}
							alt={project.title}
							class="h-full w-full object-cover transition-transform duration-500 group-hover:scale-110"
							loading="lazy"
						/>
						<!-- Tag -->
						<span class="{project.color} absolute left-4 bottom-4 rounded-full px-3 py-1 text-xs font-bold text-white">
							{project.tag}
						</span>
					</div>
					<div class="p-5">
						<h3 class="mb-1 text-lg font-bold text-white group-hover:text-accent">
							{project.title}
						</h3>
						<p class="text-sm text-neutral-400">{project.duration}</p>
					</div>
				</a>
			{/each}
		</div>
	</div>
</section>
