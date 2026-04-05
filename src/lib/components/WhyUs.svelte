<script lang="ts">
	const reasons = [
		{
			icon: 'qualite',
			title: 'Qualité irréprochable',
			description:
				'Sélection rigoureuse des matériaux et contrôles stricts à chaque étape pour garantir une finition parfaite. Zéro compromis sur la qualité.'
		},
		{
			icon: 'expertise',
			title: 'Expertise reconnue',
			description:
				'Une équipe d\'ingénieurs et d\'artisans hautement qualifiés maîtrisant les dernières techniques du BTP. Plus de 15 ans de savoir-faire.'
		},
		{
			icon: 'suivi',
			title: 'Suivi client personnalisé',
			description:
				'Un interlocuteur unique dédié à votre projet, vous tenant informé de l\'avancée des travaux en temps réel. Votre satisfaction est notre priorité.'
		},
		{
			icon: 'delais',
			title: 'Respect des délais',
			description:
				'Une planification méticuleuse et une gestion proactive des aléas pour une livraison à la date convenue. Chaque jour compte.'
		}
	];
</script>

<section id="a-propos" class="section-padding-lg bg-neutral-50">
	<div class="mx-auto max-w-7xl px-6">
		<div class="grid items-center gap-16 lg:grid-cols-2">
			<!-- Image côté gauche -->
			<div class="relative">
				<div class="overflow-hidden rounded-2xl shadow-xl">
					<img
						src="/images/why-us.jpg"
						alt="Réalisation MAKTOUM-BTP - Construction de qualité au Sénégal"
						class="aspect-[4/3] w-full object-cover"
						loading="lazy"
					/>
				</div>
				<!-- Badge ISO -->
				<div class="absolute -bottom-6 -right-2 rounded-xl bg-white p-4 shadow-xl md:-right-6">
					<div class="flex items-center gap-3">
						<div class="flex h-14 w-14 items-center justify-center rounded-full bg-accent/10">
							<svg class="h-7 w-7 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 18.75h-9m9 0a3 3 0 013 3h-15a3 3 0 013-3m9 0v-3.375c0-.621-.503-1.125-1.125-1.125h-.871M7.5 18.75v-3.375c0-.621.504-1.125 1.125-1.125h.872m5.007 0H9.497m5.007 0a7.454 7.454 0 01-.982-3.172M9.497 14.25a7.454 7.454 0 00.981-3.172M5.25 4.236c-.982.143-1.954.317-2.916.52A6.003 6.003 0 007.73 9.728M5.25 4.236V4.5c0 2.108.966 3.99 2.48 5.228M5.25 4.236V2.721C7.456 2.41 9.71 2.25 12 2.25c2.291 0 4.545.16 6.75.47v1.516M18.75 4.236c.982.143 1.954.317 2.916.52A6.003 6.003 0 0016.27 9.728M18.75 4.236V4.5c0 2.108-.966 3.99-2.48 5.228m0 0a6.023 6.023 0 01-7.54 0" /></svg>
						</div>
						<div>
							<p class="text-sm font-bold text-dark">ISO 9001</p>
							<p class="text-xs text-neutral-500">Certifié qualité</p>
						</div>
					</div>
				</div>
			</div>

			<!-- Contenu côté droit -->
			<div>
				<h2 class="mb-6 text-3xl font-black text-dark md:text-4xl">
					Pourquoi nous choisir ?
				</h2>
				<p class="mb-10 text-lg text-neutral-500">
					Notre engagement va au-delà de la simple construction. Nous bâtissons
					des relations durables basées sur la confiance et l'excellence.
				</p>

				<div class="space-y-8">
					{#each reasons as reason}
						<div class="flex gap-4">
							<div
								class="flex h-12 w-12 shrink-0 items-center justify-center rounded-xl bg-accent/10 text-accent"
							>
								{#if reason.icon === 'qualite'}
									<svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12c0 1.268-.63 2.39-1.593 3.068a3.745 3.745 0 01-1.043 3.296 3.745 3.745 0 01-3.296 1.043A3.745 3.745 0 0112 21c-1.268 0-2.39-.63-3.068-1.593a3.746 3.746 0 01-3.296-1.043 3.745 3.745 0 01-1.043-3.296A3.745 3.745 0 013 12c0-1.268.63-2.39 1.593-3.068a3.745 3.745 0 011.043-3.296 3.746 3.746 0 013.296-1.043A3.746 3.746 0 0112 3c1.268 0 2.39.63 3.068 1.593a3.746 3.746 0 013.296 1.043 3.746 3.746 0 011.043 3.296A3.745 3.745 0 0121 12z" /></svg>
								{:else if reason.icon === 'expertise'}
									<svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 18.75h-9m9 0a3 3 0 013 3h-15a3 3 0 013-3m9 0v-3.375c0-.621-.503-1.125-1.125-1.125h-.871M7.5 18.75v-3.375c0-.621.504-1.125 1.125-1.125h.872m5.007 0H9.497m5.007 0a7.454 7.454 0 01-.982-3.172M9.497 14.25a7.454 7.454 0 00.981-3.172M5.25 4.236c-.982.143-1.954.317-2.916.52A6.003 6.003 0 007.73 9.728M5.25 4.236V4.5c0 2.108.966 3.99 2.48 5.228M5.25 4.236V2.721C7.456 2.41 9.71 2.25 12 2.25c2.291 0 4.545.16 6.75.47v1.516M18.75 4.236c.982.143 1.954.317 2.916.52A6.003 6.003 0 0016.27 9.728M18.75 4.236V4.5c0 2.108-.966 3.99-2.48 5.228m0 0a6.023 6.023 0 01-7.54 0" /></svg>
								{:else if reason.icon === 'suivi'}
									<svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0111.964-3.07M12 6.375a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0zm8.25 2.25a2.625 2.625 0 11-5.25 0 2.625 2.625 0 015.25 0z" /></svg>
								{:else if reason.icon === 'delais'}
									<svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
								{/if}
							</div>
							<div>
								<h3 class="mb-1 text-lg font-bold text-dark">{reason.title}</h3>
								<p class="text-sm leading-relaxed text-neutral-500">
									{reason.description}
								</p>
							</div>
						</div>
					{/each}
				</div>
			</div>
		</div>
	</div>
</section>
