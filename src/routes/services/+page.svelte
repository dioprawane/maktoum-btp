<script lang="ts">
	import { Header, Footer } from '$lib';

	const services = [
		{
			id: 'conception',
			title: 'Conception Architecturale',
			subtitle: 'Du rêve au plan',
			description:
				"Nous transformons votre vision en plans précis et réalisables. Notre bureau d'études intégré conçoit des projets qui allient esthétique contemporaine, fonctionnalité et respect des normes sénégalaises. De la villa individuelle au complexe résidentiel, chaque design est pensé pour le climat local, votre budget et votre mode de vie.",
			benefits: [
				'Plans 2D & 3D avec visites virtuelles avant construction',
				'Conformité aux normes urbanistiques du Sénégal',
				'Optimisation de l\'espace et de la ventilation naturelle',
				'Accompagnement pour l\'obtention du permis de construire'
			],
			image: '/images/hero-villa.jpg'
		},
		{
			id: 'etudes',
			title: 'Études Techniques',
			subtitle: 'Des fondations solides',
			description:
				"Avant de poser la première pierre, nous réalisons des études approfondies pour garantir la solidité et la pérennité de votre ouvrage. Études de sol, calculs de structure béton armé, dimensionnement des réseaux — chaque paramètre est analysé avec rigueur pour anticiper les contraintes spécifiques du terrain à Dakar, Thiès ou ailleurs au Sénégal.",
			benefits: [
				'Études géotechniques et analyse des sols',
				'Calculs de structure béton armé et charpente métallique',
				'Plans d\'exécution détaillés pour chaque corps d\'état',
				'Études thermiques adaptées au climat tropical'
			],
			image: '/images/projects/villa-alizes.jpg'
		},
		{
			id: 'travaux',
			title: 'Travaux de Construction',
			subtitle: 'L\'excellence sur chantier',
			description:
				"Du gros œuvre aux finitions, nous assurons l'exécution complète de vos travaux avec une coordination rigoureuse de tous les corps de métier. Nos équipes qualifiées interviennent sur des projets résidentiels, commerciaux et industriels à travers le Sénégal. Chaque chantier est piloté par un conducteur de travaux dédié qui veille au respect du planning et du budget.",
			benefits: [
				'Gros œuvre : fondations, dalles, murs, toiture',
				'Second œuvre : plomberie, électricité, menuiserie',
				'Suivi de chantier en temps réel avec rapports hebdomadaires',
				'Garantie décennale sur l\'ensemble des travaux'
			],
			image: '/images/projects/residence-teranga.jpg'
		},
		{
			id: 'materiaux',
			title: 'Fourniture de Matériaux',
			subtitle: 'La qualité à la source',
			description:
				"Grâce à notre réseau de fournisseurs agréés au Sénégal et à l'international, nous sourçons des matériaux de première qualité aux meilleurs tarifs. Ciment, acier, briques vibrées, carrelage, sanitaires — nous approvisionnons votre chantier avec des produits certifiés, livrés dans les délais. Nos briques vibrées MAKTOUM-BTP sont reconnues pour leur résistance supérieure.",
			benefits: [
				'Briques vibrées MAKTOUM-BTP fabrication locale',
				'Partenariats avec les meilleurs fournisseurs du marché',
				'Livraison sur chantier dans tout le Sénégal',
				'Tarifs compétitifs grâce à nos volumes d\'achat'
			],
			image: '/images/projects/siege-horizon.jpg'
		},
		{
			id: 'formation',
			title: 'Formation & Conseil',
			subtitle: 'Le savoir-faire partagé',
			description:
				"Nous investissons dans le capital humain en proposant des programmes de formation adaptés aux réalités du terrain africain. Nos formations couvrent les techniques de construction modernes, la lecture de plans, la sécurité sur chantier et la gestion de projet BTP. Destinées aux professionnels comme aux particuliers qui souhaitent mieux comprendre leur projet.",
			benefits: [
				'Formations certifiantes en techniques de construction',
				'Modules sécurité chantier conformes aux normes',
				'Conseil technique pour les maîtres d\'ouvrage',
				'Accompagnement à la maîtrise d\'ouvrage déléguée'
			],
			image: '/images/why-us.jpg'
		}
	];

	const stats = [
		{ value: '250+', label: 'Projets livrés' },
		{ value: '15+', label: "Années d'expérience" },
		{ value: '100%', label: 'Clients satisfaits' },
		{ value: '50+', label: 'Experts qualifiés' }
	];

	const process = [
		{
			step: '01',
			title: 'Consultation',
			description: 'Échange sur vos besoins, votre budget et votre vision. Visite du terrain si nécessaire.'
		},
		{
			step: '02',
			title: 'Étude & Conception',
			description: 'Élaboration des plans, études techniques et devis détaillé. Validation avant lancement.'
		},
		{
			step: '03',
			title: 'Réalisation',
			description: 'Exécution des travaux avec suivi rigoureux, rapports réguliers et respect des délais.'
		},
		{
			step: '04',
			title: 'Livraison',
			description: 'Réception des travaux, contrôle qualité final et remise des clés. Garantie décennale incluse.'
		}
	];
</script>

<svelte:head>
	<title>Nos Services | MAKTOUM-BTP - Construction, Études & Matériaux au Sénégal</title>
	<meta
		name="description"
		content="Découvrez les services de MAKTOUM-BTP : conception architecturale, études techniques, travaux de construction, fourniture de matériaux et formation. Devis gratuit à Dakar et au Sénégal."
	/>
	<meta
		name="keywords"
		content="services BTP Sénégal, construction Dakar, études techniques, matériaux construction, briques vibrées, architecte Dakar, travaux bâtiment Thiès, formation BTP Afrique"
	/>
</svelte:head>

<Header />

<main>
	<!-- ═══════════════════════════════════════════════════════════════
	     HERO — SERVICES
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden bg-dark pt-28 pb-20 lg:pt-36 lg:pb-28">
		<!-- Motif décoratif -->
		<div class="pointer-events-none absolute inset-0 bg-[url('data:image/svg+xml,%3Csvg%20width%3D%2260%22%20height%3D%2260%22%20viewBox%3D%220%200%2060%2060%22%20xmlns%3D%22http%3A//www.w3.org/2000/svg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cg%20fill%3D%22%23ffffff%22%20fill-opacity%3D%220.03%22%3E%3Cpath%20d%3D%22M36%2034v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6%2034v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6%204V0H4v4H0v2h4v4h2V6h4V4H6z%22/%3E%3C/g%3E%3C/g%3E%3C/svg%3E')] opacity-50"></div>
		<div class="pointer-events-none absolute top-20 right-0 h-96 w-96 rounded-full bg-accent/5 blur-3xl"></div>

		<div class="relative mx-auto max-w-7xl px-6">
			<div class="mx-auto max-w-3xl text-center">
				<span
					class="mb-5 inline-flex items-center gap-2 rounded-full bg-white/10 px-4 py-1.5 text-sm font-semibold text-accent"
				>
					<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
						<path stroke-linecap="round" stroke-linejoin="round" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.066 2.573c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.573 1.066c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.066-2.573c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
						<path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
					</svg>
					Nos Expertises
				</span>
				<h1 class="mb-6 text-4xl leading-[1.1] font-black tracking-tight text-white md:text-5xl lg:text-6xl">
					Des services complets pour
					<span class="text-accent">tous vos projets</span>
				</h1>
				<p class="mx-auto mb-10 max-w-2xl text-lg leading-relaxed text-neutral-300">
					De la conception à la livraison, MAKTOUM-BTP maîtrise chaque maillon de
					la chaîne de construction. Une expertise locale, des standards internationaux.
				</p>
				<!-- Navigation rapide -->
				<div class="flex flex-wrap justify-center gap-3">
					{#each services as service}
						<a
							href="#{service.id}"
							class="rounded-full border border-white/20 px-5 py-2 text-sm font-medium text-white/80 transition-all hover:border-accent hover:bg-accent hover:text-white"
						>
							{service.title.split(' ')[0]}
						</a>
					{/each}
				</div>
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     STATS BANDE
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="border-b border-neutral-200 bg-white">
		<div class="mx-auto grid max-w-7xl grid-cols-2 gap-6 px-6 py-10 md:grid-cols-4">
			{#each stats as stat}
				<div class="text-center">
					<p class="text-3xl font-black text-dark md:text-4xl">
						{stat.value}
					</p>
					<p class="mt-1 text-sm text-neutral-500">{stat.label}</p>
				</div>
			{/each}
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     SERVICES DÉTAILLÉS — Alternance gauche/droite
	     ═══════════════════════════════════════════════════════════════ -->
	{#each services as service, i}
		<section
			id={service.id}
			class="section-padding-lg {i % 2 === 0 ? 'bg-white' : 'bg-neutral-50'}"
		>
			<div class="mx-auto max-w-7xl px-6">
				<div class="grid items-center gap-12 lg:grid-cols-2 lg:gap-20 {i % 2 === 1 ? 'lg:[direction:rtl]' : ''}">
					<!-- Image -->
					<div class="overflow-hidden rounded-2xl shadow-xl {i % 2 === 1 ? 'lg:[direction:ltr]' : ''}">
						<img
							src={service.image}
							alt={service.title + ' - MAKTOUM-BTP Sénégal'}
							class="aspect-[4/3] w-full object-cover transition-transform duration-500 hover:scale-105"
							loading="lazy"
						/>
					</div>

					<!-- Contenu -->
					<div class="{i % 2 === 1 ? 'lg:[direction:ltr]' : ''}">
						<span class="mb-3 inline-block rounded-full bg-accent/10 px-4 py-1.5 text-sm font-semibold text-accent">
							{service.subtitle}
						</span>
						<h2 class="mb-5 text-3xl font-black text-dark md:text-4xl">
							{service.title}
						</h2>
						<p class="mb-8 leading-relaxed text-neutral-600">
							{service.description}
						</p>

						<!-- Bénéfices -->
						<ul class="mb-8 space-y-3">
							{#each service.benefits as benefit}
								<li class="flex items-start gap-3">
									<svg class="mt-0.5 h-5 w-5 shrink-0 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
										<path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
									</svg>
									<span class="text-sm text-neutral-600">{benefit}</span>
								</li>
							{/each}
						</ul>

						<!-- CTA -->
						<a
							href="/devis"
							class="inline-flex items-center gap-2 rounded-full bg-accent px-7 py-3 text-sm font-semibold text-white shadow-lg shadow-accent/30 transition-all hover:bg-accent-dark hover:shadow-xl"
						>
							Demander un devis
							<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
							</svg>
						</a>
					</div>
				</div>
			</div>
		</section>
	{/each}

	<!-- ═══════════════════════════════════════════════════════════════
	     PROCESSUS DE TRAVAIL
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="section-padding-lg bg-dark">
		<div class="mx-auto max-w-7xl px-6">
			<div class="mx-auto mb-16 max-w-2xl text-center">
				<span class="mb-3 inline-flex items-center gap-2 rounded-full bg-white/10 px-4 py-1.5 text-sm font-semibold text-accent">
					<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
						<path stroke-linecap="round" stroke-linejoin="round" d="M3.75 6A2.25 2.25 0 016 3.75h2.25A2.25 2.25 0 0110.5 6v2.25a2.25 2.25 0 01-2.25 2.25H6a2.25 2.25 0 01-2.25-2.25V6zM3.75 15.75A2.25 2.25 0 016 13.5h2.25a2.25 2.25 0 012.25 2.25V18a2.25 2.25 0 01-2.25 2.25H6A2.25 2.25 0 013.75 18v-2.25zM13.5 6a2.25 2.25 0 012.25-2.25H18A2.25 2.25 0 0120.25 6v2.25A2.25 2.25 0 0118 10.5h-2.25a2.25 2.25 0 01-2.25-2.25V6zM13.5 15.75a2.25 2.25 0 012.25-2.25H18a2.25 2.25 0 012.25 2.25V18A2.25 2.25 0 0118 20.25h-2.25A2.25 2.25 0 0113.5 18v-2.25z" />
					</svg>
					Notre Méthodologie
				</span>
				<h2 class="mb-4 text-3xl font-black text-white md:text-4xl">
					Comment nous travaillons
				</h2>
				<p class="text-lg text-neutral-400">
					Un processus clair et transparent, de votre premier appel à la remise
					des clés.
				</p>
			</div>

			<div class="grid gap-8 sm:grid-cols-2 lg:grid-cols-4">
				{#each process as step, i}
					<div class="group relative rounded-2xl border border-white/10 bg-white/5 p-8 backdrop-blur-sm transition-all hover:border-accent/30 hover:bg-white/10">
						<!-- Numéro -->
						<span class="mb-4 inline-block text-4xl font-black text-accent/30 transition-colors group-hover:text-accent">
							{step.step}
						</span>
						<h3 class="mb-3 text-lg font-bold text-white">{step.title}</h3>
						<p class="text-sm leading-relaxed text-neutral-400">
							{step.description}
						</p>
						<!-- Connecteur -->
						{#if i < process.length - 1}
							<div class="absolute top-12 -right-4 hidden text-accent/30 lg:block">
								<svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
									<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
								</svg>
							</div>
						{/if}
					</div>
				{/each}
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     CTA FINAL
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden py-20">
		<div class="absolute inset-0 bg-gradient-to-r from-accent via-accent-dark to-primary-900"></div>
		<div class="absolute inset-0 bg-[url('data:image/svg+xml,%3Csvg%20width%3D%2260%22%20height%3D%2260%22%20viewBox%3D%220%200%2060%2060%22%20xmlns%3D%22http%3A//www.w3.org/2000/svg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cg%20fill%3D%22%23ffffff%22%20fill-opacity%3D%220.05%22%3E%3Cpath%20d%3D%22M36%2034v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6%2034v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6%204V0H4v4H0v2h4v4h2V6h4V4H6z%22/%3E%3C/g%3E%3C/g%3E%3C/svg%3E')] opacity-30"></div>
		<div class="relative mx-auto max-w-3xl px-6 text-center">
			<h2 class="mb-4 text-3xl font-black text-white md:text-4xl">
				Un projet en tête ?<br />Parlons-en dès aujourd'hui
			</h2>
			<p class="mb-8 text-lg text-white/80">
				Obtenez un devis gratuit et personnalisé sous 48h. Nos experts étudient
				votre projet sans engagement.
			</p>
			<div class="flex flex-wrap justify-center gap-4">
				<a
					href="/devis"
					class="inline-flex items-center gap-2 rounded-full bg-white px-8 py-3.5 text-base font-semibold text-accent shadow-lg transition-all hover:shadow-xl"
				>
					Obtenir un devis gratuit
				</a>
				<a
					href="https://wa.me/221777424556"
					target="_blank"
					rel="noopener noreferrer"
					class="inline-flex items-center gap-2 rounded-full border-2 border-white px-8 py-3.5 text-base font-semibold text-white transition-all hover:bg-white hover:text-accent"
				>
					<svg class="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
						<path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
					</svg>
					77 742 45 56
				</a>
			</div>
		</div>
	</section>
</main>

<Footer />
