<script lang="ts">
	const services = [
		{
			icon: 'conception',
			title: 'Conception architecturale',
			description:
				'Design architectural innovant et plans détaillés alignés sur vos besoins et les normes en vigueur. De la villa au complexe immobilier, nous concevons des espaces qui vous ressemblent.',
			link: '/services#conception'
		},
		{
			icon: 'etudes',
			title: 'Études techniques',
			description:
				'Analyses structurelles, études de sol et dimensionnement précis pour garantir la solidité de l\'ouvrage. Chaque projet démarre sur des bases solides.',
			link: '/services#etudes',
			popular: true
		},
		{
			icon: 'travaux',
			title: 'Travaux de construction',
			description:
				'Exécution rigoureuse sur chantier, coordination des corps d\'état et respect strict des plannings. Votre projet livré dans les délais convenus.',
			link: '/services#travaux'
		},
		{
			icon: 'materiaux',
			title: 'Fourniture de matériaux',
			description:
				'Sélection et approvisionnement de matériaux de première qualité pour des finitions durables. Des fondations à la toiture, nous sourçons le meilleur.',
			link: '/services#materiaux'
		},
		{
			icon: 'formation',
			title: 'Formation',
			description:
				'Transmission de notre savoir-faire aux équipes techniques pour assurer l\'excellence continue. Des programmes adaptés aux réalités du terrain africain.',
			link: '/services#formation'
		}
	];
</script>

<section id="services" class="section-padding bg-white">
	<div class="mx-auto max-w-7xl px-6">
		<!-- En-tête -->
		<div class="mx-auto mb-16 max-w-2xl text-center">
			<span class="mb-3 inline-flex items-center gap-2 rounded-full bg-accent/10 px-4 py-1.5 text-sm font-semibold text-accent">
				<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.066 2.573c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.573 1.066c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.066-2.573c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" /><path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" /></svg>
				Nos Services
			</span>
			<h2 class="mb-4 text-3xl font-black text-dark md:text-4xl">
				Nos Domaines d'Expertise
			</h2>
			<p class="text-lg text-neutral-500">
				Une maîtrise complète de la chaîne de valeur de la construction, garantissant qualité
				et cohérence à chaque étape de votre projet au Sénégal.
			</p>
		</div>

		<!-- Grille services -->
		<div class="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
			{#each services as service, i}
				<div
					class="group relative rounded-2xl border border-neutral-100 bg-white p-8 transition-all duration-300 hover:-translate-y-1 hover:shadow-xl {i >= 3 ? 'lg:col-span-1' : ''}"
				>
					{#if service.popular}
						<span class="absolute right-4 top-4 rounded-full bg-accent px-3 py-1 text-xs font-bold text-white">
							Populaire
						</span>
					{/if}
					<div class="mb-5 flex h-14 w-14 items-center justify-center rounded-xl bg-accent/10 text-accent">
						{#if service.icon === 'conception'}
							<svg class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 21h19.5m-18-18v18m10.5-18v18m6-13.5V21M6.75 6.75h.75m-.75 3h.75m-.75 3h.75m3-6h.75m-.75 3h.75m-.75 3h.75M6.75 21v-3.375c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125V21M3 3h12m-.75 4.5H21m-3.75 0h.008v.008h-.008V7.5zm0 3h.008v.008h-.008v-.008zm0 3h.008v.008h-.008v-.008z" /></svg>
						{:else if service.icon === 'etudes'}
							<svg class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12h3.75M9 15h3.75M9 18h3.75m3 .75H18a2.25 2.25 0 002.25-2.25V6.108c0-1.135-.845-2.098-1.976-2.192a48.424 48.424 0 00-1.123-.08m-5.801 0c-.065.21-.1.433-.1.664 0 .414.336.75.75.75h4.5a.75.75 0 00.75-.75 2.25 2.25 0 00-.1-.664m-5.8 0A2.251 2.251 0 0113.5 2.25H15c1.012 0 1.867.668 2.15 1.586m-5.8 0c-.376.023-.75.05-1.124.08C9.095 4.01 8.25 4.973 8.25 6.108V8.25m0 0H4.875c-.621 0-1.125.504-1.125 1.125v11.25c0 .621.504 1.125 1.125 1.125h9.75c.621 0 1.125-.504 1.125-1.125V9.375c0-.621-.504-1.125-1.125-1.125H8.25zM6.75 12h.008v.008H6.75V12zm0 3h.008v.008H6.75V15zm0 3h.008v.008H6.75V18z" /></svg>
						{:else if service.icon === 'travaux'}
							<svg class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M11.42 15.17L17.25 21A2.652 2.652 0 0021 17.25l-5.877-5.877M11.42 15.17l2.496-3.03c.317-.384.74-.626 1.208-.766M11.42 15.17l-4.655 5.653a2.548 2.548 0 11-3.586-3.586l6.837-5.63m5.108-.233c.55-.164 1.163-.188 1.743-.14a4.5 4.5 0 004.486-6.336l-3.276 3.277a3.004 3.004 0 01-2.25-2.25l3.276-3.276a4.5 4.5 0 00-6.336 4.486c.091 1.076-.071 2.264-.904 2.95l-.102.085m-1.745 1.437L5.909 7.5H4.5L2.25 3.75l1.5-1.5L7.5 4.5v1.409l4.26 4.26m-1.745 1.437l1.745-1.437m6.615 8.206L15.75 15.75M4.867 19.125h.008v.008h-.008v-.008z" /></svg>
						{:else if service.icon === 'materiaux'}
							<svg class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M20.25 7.5l-.625 10.632a2.25 2.25 0 01-2.247 2.118H6.622a2.25 2.25 0 01-2.247-2.118L3.75 7.5M10 11.25h4M3.375 7.5h17.25c.621 0 1.125-.504 1.125-1.125v-1.5c0-.621-.504-1.125-1.125-1.125H3.375c-.621 0-1.125.504-1.125 1.125v1.5c0 .621.504 1.125 1.125 1.125z" /></svg>
						{:else if service.icon === 'formation'}
							<svg class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M4.26 10.147a60.436 60.436 0 00-.491 6.347A48.627 48.627 0 0112 20.904a48.627 48.627 0 018.232-4.41 60.46 60.46 0 00-.491-6.347m-15.482 0a50.57 50.57 0 00-2.658-.813A59.905 59.905 0 0112 3.493a59.902 59.902 0 0110.399 5.84c-.896.248-1.783.52-2.658.814m-15.482 0A50.697 50.697 0 0112 13.489a50.702 50.702 0 017.74-3.342M6.75 15a.75.75 0 100-1.5.75.75 0 000 1.5zm0 0v-3.675A55.378 55.378 0 0112 8.443m-7.007 11.55A5.981 5.981 0 006.75 15.75v-1.5" /></svg>
						{/if}
					</div>
					<h3 class="mb-3 text-xl font-bold text-dark">{service.title}</h3>
					<p class="mb-6 text-sm leading-relaxed text-neutral-500">
						{service.description}
					</p>
					<a
						href={service.link}
						class="inline-flex items-center gap-1 text-sm font-semibold text-accent transition-colors hover:text-accent-dark"
					>
						En savoir plus
						<svg class="h-4 w-4 transition-transform group-hover:translate-x-1" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
						</svg>
					</a>
				</div>
			{/each}
		</div>
	</div>
</section>
